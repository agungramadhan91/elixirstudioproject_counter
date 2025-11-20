defmodule LabPhoenixLive.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      LabPhoenixLiveWeb.Telemetry,
      LabPhoenixLive.Repo,
      {DNSCluster, query: Application.get_env(:lab_phoenix_live, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: LabPhoenixLive.PubSub},
      # Start a worker by calling: LabPhoenixLive.Worker.start_link(arg)
      # {LabPhoenixLive.Worker, arg},
      # Start to serve requests, typically the last entry
      LabPhoenixLiveWeb.Endpoint,

      LabPhoenixLive.Counter
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: LabPhoenixLive.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    LabPhoenixLiveWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
