defmodule TaskBoard.Repo.Migrations.CreateTasks do
  use Ecto.Migration

  def change do
    create table(:tasks) do
      add :name, :string
      add :status, :string
      add :group, references(:groups, on_delete: :nothing)

      timestamps(type: :utc_datetime)
    end

    create index(:tasks, [:group])
  end
end
