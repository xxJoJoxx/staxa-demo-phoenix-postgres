import Config

config :staxa_demo, StaxaDemoWeb.Endpoint,
  cache_static_manifest: "priv/static/cache_manifest.json"

config :logger, level: :info
