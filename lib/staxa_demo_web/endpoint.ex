defmodule StaxaDemoWeb.Endpoint do
  use Phoenix.Endpoint, otp_app: :staxa_demo

  @session_options [
    store: :cookie,
    key: "_staxa_demo_key",
    signing_salt: "staxa_demo",
    same_site: "Lax"
  ]

  plug Plug.Static,
    at: "/",
    from: :staxa_demo,
    gzip: false,
    only: StaxaDemoWeb.static_paths()

  if code_reloading? do
    plug Phoenix.CodeReloader
    plug Phoenix.Ecto.CheckRepoStatus, otp_app: :staxa_demo
  end

  plug Plug.RequestId
  plug Plug.Telemetry, event_prefix: [:phoenix, :endpoint]

  plug Plug.Parsers,
    parsers: [:urlencoded, :multipart, :json],
    pass: ["*/*"],
    json_decoder: Phoenix.json_library()

  plug Plug.MethodOverride
  plug Plug.Head
  plug Plug.Session, @session_options
  plug StaxaDemoWeb.Router
end
