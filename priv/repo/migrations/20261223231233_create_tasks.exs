defmodule TaskBoard.Repo.Migrations.CreateTasks do
  use Ecto.Migration

  def change do
    create table(:tasks) do
      add :name, :string
      add :status, :string, null: false
      add :number, :integer
      add :started_at, :utc_datetime
      add :finished_at, :utc_datetime
      add :group_id, references(:groups, on_delete: :nothing)

      timestamps(type: :utc_datetime)
    end

    create index(:tasks, [:group_id])
  end
end
