defmodule LittleRedRecord.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      LittleRedRecordWeb.Telemetry,
      LittleRedRecord.Repo,
      {DNSCluster, query: Application.get_env(:little_red_record, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: LittleRedRecord.PubSub},
      # Start the Finch HTTP client for sending emails
      {Finch, name: LittleRedRecord.Finch},
      # Start a worker by calling: LittleRedRecord.Worker.start_link(arg)
      # {LittleRedRecord.Worker, arg},
      # Start to serve requests, typically the last entry
      LittleRedRecordWeb.Endpoint
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: LittleRedRecord.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  @spec config_change(any(), any(), any()) :: :ok
  def config_change(changed, _new, removed) do
    LittleRedRecordWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
