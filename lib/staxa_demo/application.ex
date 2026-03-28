defmodule StaxaDemo.Application do
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      StaxaDemoWeb.Telemetry,
      StaxaDemo.Repo,
      {Phoenix.PubSub, name: StaxaDemo.PubSub},
      StaxaDemoWeb.Endpoint
    ]

    opts = [strategy: :one_for_one, name: StaxaDemo.Supervisor]
    Supervisor.start_link(children, opts)
  end

  @impl true
  def config_change(changed, _new, removed) do
    StaxaDemoWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
