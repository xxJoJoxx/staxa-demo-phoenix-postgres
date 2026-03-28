defmodule StaxaDemo.Repo do
  use Ecto.Repo,
    otp_app: :staxa_demo,
    adapter: Ecto.Adapters.Postgres
end
