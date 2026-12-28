defmodule TaskBoard.Repo.Migrations.CreateGroupCounters do
  use Ecto.Migration

  def change do
    create table(:group_counters) do
      add :last_number, :integer, default: 0
      add :group_id, references(:groups, on_delete: :nothing), primary_key: true

      timestamps(type: :utc_datetime)
    end
  end
end
