defmodule TaskBoard.GroupCounter do
  use Ecto.Schema

  @primary_key {:group_id, :integer, autogenerate: false}

  schema "group_counters" do
    belongs_to :group, TaskBoard.Groups.Group, define_field: false
    field :last_number, :integer, default: 0

    timestamps(type: :utc_datetime)
  end
end
