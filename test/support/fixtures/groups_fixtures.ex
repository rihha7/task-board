defmodule TaskBoard.GroupsFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `TaskBoard.Groups` context.
  """

  @doc """
  Generate a group.
  """
  def group_fixture(attrs \\ %{}) do
    {:ok, group} =
      attrs
      |> Enum.into(%{
        name: "some name",
        slug: "some slug"
      })
      |> TaskBoard.Groups.create_group()

    group
  end

  @doc """
  Generate a task.
  """
  def task_fixture(attrs \\ %{}) do
    {:ok, task} =
      attrs
      |> Enum.into(%{
        name: "some name",
        status: "some status"
      })
      |> TaskBoard.Groups.create_task()

    task
  end
end
