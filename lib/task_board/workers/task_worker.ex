defmodule TaskBoard.Workers.TaskWorker do
  use GenServer
  alias TaskBoard.Repo
  alias TaskBoard.Groups
  alias TaskBoard.Groups.Task
  alias TaskBoard.Workers.PidStore

  def start_link(task_id), do: GenServer.start_link(__MODULE__, task_id, name: nil)

  def init(task_id) do
    send(self(), :tick)
    {:ok, {task_id, :pending}}
  end

  def handle_info(:tick, {task_id, :pending}) do
    task = TaskBoard.Repo.get!(TaskBoard.Groups.Task, task_id)
    Groups.start_task(task)

    Elixir.Task.Supervisor.async_nolink(TaskBoard.TaskSupervisor, fn ->
      result =
        try do
          Process.sleep(5_000)
          if System.get_env("FORCE_FAIL") do
            raise "forced failure for testing"
          end
          :ok
        rescue
          e -> {:error, e}
        end

      {:task_result, task_id, result}
    end)

    {:noreply, {task_id, :working}} 
  end

  def handle_info({:DOWN, _ref, :process, _pid, _reason}, state), do: {:noreply, state}
  def handle_info({_ref, {:task_result, task_id, result}}, {task_id, :working}) do
    task = Repo.get!(Task, task_id) 

    case result do
      :ok ->
        PidStore.mark_done(task_id)
        Groups.finish_task(task, :available)
        {:stop, :normal, {task_id, :done}}
      {:error, _} ->
        PidStore.mark_failed(task_id, self())
        Groups.finish_task(task, :failed)
        {:noreply, {task_id, :pending}}
    end
  end


  def handle_call(:retry, _from, {task_id, :pending}) do
    send(self(), :tick)
    {:reply, :ok, {task_id, :pending}}
  end

  def handle_call(:retry, _from, {task_id, :working}), do: {:reply, :busy, {task_id, :working}}
end
