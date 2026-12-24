defmodule TaskBoard.Repo do
  use Ecto.Repo,
    otp_app: :task_board,
    adapter: Ecto.Adapters.Postgres
end
