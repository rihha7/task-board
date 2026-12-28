defmodule TaskBoard.Groups do
  alias TaskBoard.GroupCounter
  
  @max_groups 100
  @max_tasks 200

  @moduledoc """
  The Groups context.
  """

  import Ecto.Query, warn: false
  alias TaskBoard.Repo

  alias TaskBoard.Groups.Group

  @doc """
  Returns the list of groups.

  ## Examples

      iex> list_groups()
      [%Group{}, ...]

  """
  def list_groups, do: from(g in Group, order_by: [asc: g.inserted_at]) |> Repo.all()

  @doc """
  Gets a single group.

  Raises `Ecto.NoResultsError` if the Group does not exist.

  ## Examples

      iex> get_group!(123)
      %Group{}

      iex> get_group!(456)
      ** (Ecto.NoResultsError)

  """
  def get_group!(id), do: Repo.get!(Group, id)

  @doc """
  Creates a group.

  ## Examples

      iex> create_group(%{field: value})
      {:ok, %Group{}}

      iex> create_group(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_group(attrs) do
    count = Repo.aggregate(Group, :count)

    if count > @max_groups do
      {:error, :too_many_groups}
    else
      %Group{}
      |> Group.changeset(attrs)
      |> Repo.insert()
    end
  end

  @doc """
  Updates a group.

  ## Examples

      iex> update_group(group, %{field: new_value})
      {:ok, %Group{}}

      iex> update_group(group, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_group(%Group{} = group, attrs) do
    group
    |> Group.changeset(attrs)
    |> Repo.update()
  end

  @doc """
  Deletes a group.

  ## Examples

      iex> delete_group(group)
      {:ok, %Group{}}

      iex> delete_group(group)
      {:error, %Ecto.Changeset{}}

  """
  def delete_group(%Group{} = group) do
    Repo.delete(group)
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking group changes.

  ## Examples

      iex> change_group(group)
      %Ecto.Changeset{data: %Group{}}

  """
  def change_group(%Group{} = group, attrs \\ %{}) do
    Group.changeset(group, attrs)
  end

  alias TaskBoard.Groups.Task

  @doc """
  Returns the list of tasks.

  ## Examples

      iex> list_tasks()
      [%Task{}, ...]

  """
  def list_tasks(group_id), do: Repo.all(from t in Task, where: t.group_id == ^group_id, order_by: t.number)

  @doc """
  Gets a single task.

  Raises `Ecto.NoResultsError` if the Task does not exist.

  ## Examples

      iex> get_task!(123)
      %Task{}

      iex> get_task!(456)
      ** (Ecto.NoResultsError)

  """
  def get_task!(id), do: Repo.get!(Task, id)

  @doc """
  Creates a task.

  ## Examples

      iex> create_task(%{field: value})
      {:ok, %Task{}}

      iex> create_task(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_task(group_id, attrs) do
    # Grab the next number (locks the counter row)
    number = next_number(group_id)

    count = Repo.aggregate(Task, :count)
    
    if count > @max_tasks do
      {:error, :too_many_tasks}
    else
      # Insert the task as `:pending`
      %Task{}
      |> Task.changeset(attrs)
      |> Ecto.Changeset.change(%{number: number, group_id: group_id, status: :pending})
      |> Repo.insert()
      |> case do
        {:ok, task} ->
          TaskBoard.Workers.TaskWorker.start_link(task.id)
          {:ok, task}

        {:error, changeset} ->
          {:error, changeset}
      end
    end
  end


  def start_task(task) do
    task
    |> Ecto.Changeset.change(status: :pending)
    |> Repo.update!()
  end

  def finish_task(task, :available) do
    task
    |> Ecto.Changeset.change(status: :available, finished_at: nil)
    |> Repo.update!()
  end
  
  def finish_task(task, status) when status in [:completed, :failed, :aborted] do
    now = DateTime.utc_now() |> DateTime.truncate(:second)
    task
    |> Ecto.Changeset.change(status: status, finished_at: now)
    |> Repo.update!()
  end



  @doc """
  Updates a task.

  ## Examples

      iex> update_task(task, %{field: new_value})
      {:ok, %Task{}}

      iex> update_task(task, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_task(%Task{} = task, attrs) do
    task
    |> Task.changeset(attrs)
    |> Repo.update()
  end

  @doc """
  Deletes a task.

  ## Examples

      iex> delete_task(task)
      {:ok, %Task{}}

      iex> delete_task(task)
      {:error, %Ecto.Changeset{}}

  """
  def delete_task(%Task{} = task) do
    Repo.delete(task)
  end

  def update_status(%Task{} = task, new_status) do
    now = DateTime.utc_now() |> DateTime.truncate(:second)

    attrs =
      case new_status do
        :in_progress -> %{status: new_status, started_at: now}
        :completed   -> %{status: new_status, finished_at: now, started_at: task.started_at || now}
        :aborted     -> %{status: new_status, finished_at: now, started_at: task.started_at || now}
        other        -> %{status: other, started_at: nil} # :failed, :pending, :available
      end

    task
    |> Ecto.Changeset.change(attrs)
    |> Repo.update()
  end

  def status_counts(group_id) do
    Repo.all(
      from t in Task,
      where: t.group_id == ^group_id,
      group_by: t.status,
      select: {t.status, count(t.id)}
    ) |> Map.new()
  end

  defp next_number(group_id) do
    Repo.transaction(fn ->
      counter =
        from(c in GroupCounter, where: c.group_id == ^group_id, lock: "FOR UPDATE")
        |> Repo.one()

      counter =
        case counter do
          nil -> %GroupCounter{group_id: group_id, last_number: 0} |> Repo.insert!()
          c   -> c
        end

        next = counter.last_number + 1
        counter |> Ecto.Changeset.change(last_number: next) |> Repo.update!()
        next
    end) |> elem(1)
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking task changes.

  ## Examples

      iex> change_task(task)
      %Ecto.Changeset{data: %Task{}}

  """
  def change_task(%Task{} = task, attrs \\ %{}) do
    Task.changeset(task, attrs)
  end
end
