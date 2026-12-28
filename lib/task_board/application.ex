defmodule TaskBoard.Application do
  # See https://elixir.hexdocs.pm/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      TaskBoardWeb.Telemetry,
      TaskBoard.Repo,
      TaskBoard.Workers.PidStore,
      {Task.Supervisor, name: TaskBoard.TaskSupervisor},
      {DNSCluster, query: Application.get_env(:task_board, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: TaskBoard.PubSub},
      # Start a worker by calling: TaskBoard.Worker.start_link(arg)
      # {TaskBoard.Worker, arg},
      # Start to serve requests, typically the last entry
      TaskBoardWeb.Endpoint
    ]

    # See https://elixir.hexdocs.pm/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: TaskBoard.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    TaskBoardWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
