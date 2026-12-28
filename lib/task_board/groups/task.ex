defmodule TaskBoard.Groups.Task do
  use Ecto.Schema
  import Ecto.Changeset

  @statuses [:pending, :failed, :available, :in_progress, :completed, :aborted]

  schema "tasks" do
    field :name, :string
    field :status, Ecto.Enum, values: @statuses, default: :available
    field :number, :integer
    field :started_at, :utc_datetime
    field :finished_at, :utc_datetime

    belongs_to :group, TaskBoard.Groups.Group

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(task, attrs) do
    task
    |> cast(attrs, [:name, :status])
    |> validate_required([:name, :status])
  end
end
