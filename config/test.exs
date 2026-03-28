import Config

config :staxa_demo, StaxaDemo.Repo,
  username: "postgres",
  password: "postgres",
  hostname: "localhost",
  database: "staxa_demo_test#{System.get_env("MIX_TEST_PARTITION")}",
  pool: Ecto.Adapters.SQL.Sandbox,
  pool_size: System.schedulers_online() * 2

config :staxa_demo, StaxaDemoWeb.Endpoint,
  http: [ip: {127, 0, 0, 1}, port: 4002],
  secret_key_base: "test_secret_key_base_that_is_at_least_64_bytes_long_for_phoenix_framework_to_work",
  server: false

config :logger, level: :warning
config :phoenix, :plug_init_mode, :runtime
