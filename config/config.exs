import Config

config :staxa_demo,
  ecto_repos: [StaxaDemo.Repo],
  generators: [timestamp_type: :utc_datetime]

config :staxa_demo, StaxaDemoWeb.Endpoint,
  url: [host: "localhost"],
  adapter: Bandit.PhoenixAdapter,
  render_errors: [
    formats: [html: StaxaDemoWeb.ErrorHTML, json: StaxaDemoWeb.ErrorJSON],
    layout: false
  ],
  pubsub_server: StaxaDemo.PubSub,
  live_view: [signing_salt: "staxa_demo_salt"]

config :logger, :console,
  format: "$time $metadata[$level] $message\n",
  metadata: [:request_id]

config :phoenix, :json_library, Jason

import_config "#{config_env()}.exs"
