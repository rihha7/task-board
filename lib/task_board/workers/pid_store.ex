defmodule TaskBoard.Workers.PidStore do
  use Agent

  def start_link([]) do
    Agent.start_link(fn -> %{pids: %{}, failed: MapSet.new()} end, name: __MODULE__)
  end

  def mark_failed(task_id, pid) do
    Agent.update(__MODULE__, fn state ->
      %{state | pids: Map.put(state.pids, task_id, pid), failed: MapSet.put(state.failed, task_id)}
    end)
  end
  
  def mark_done(task_id) do
    Agent.update(__MODULE__, fn state ->
      %{state | pids: Map.delete(state.pids, task_id), failed: MapSet.delete(state.failed, task_id)}
    end)
  end

  def retry_all_failed do
    {failed, pids} = Agent.get(__MODULE__, fn state -> {state.failed, state.pids} end)

    failed
    |> Enum.filter(fn task_id -> is_pid(pids[task_id]) end)
    |> Task.async_stream(fn task_id ->
      GenServer.call(pids[task_id], :retry)
    end, timeout: 30_000, max_concurrency: 16)
    |> Stream.run()
  end
end
