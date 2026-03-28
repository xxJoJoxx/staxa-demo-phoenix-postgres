defmodule StaxaDemoWeb.HealthController do
  use StaxaDemoWeb, :controller

  def index(conn, _params) do
    case check_db() do
      :ok ->
        conn
        |> put_status(200)
        |> json(%{status: "ok"})

      :error ->
        conn
        |> put_status(503)
        |> json(%{status: "error", message: "Database unreachable"})
    end
  end

  defp check_db do
    try do
      Ecto.Adapters.SQL.query!(StaxaDemo.Repo, "SELECT 1")
      :ok
    rescue
      _ -> :error
    end
  end
end
