defmodule StaxaDemoWeb.Router do
  use StaxaDemoWeb, :router

  pipeline :browser do
    plug :accepts, ["html"]
    plug :fetch_session
    plug :fetch_live_flash
    plug :put_root_layout, html: {StaxaDemoWeb.Layouts, :root}
    plug :protect_from_forgery
    plug :put_secure_browser_headers
  end

  pipeline :api do
    plug :accepts, ["json"]
  end

  scope "/", StaxaDemoWeb do
    pipe_through :browser

    get "/", ContactController, :index
    get "/contacts/new", ContactController, :new
    post "/contacts", ContactController, :create
    get "/contacts/:id", ContactController, :show
    get "/contacts/:id/edit", ContactController, :edit
    put "/contacts/:id", ContactController, :update
    patch "/contacts/:id", ContactController, :update
    post "/contacts/:id/delete", ContactController, :delete
    delete "/contacts/:id", ContactController, :delete_via_method
  end

  scope "/", StaxaDemoWeb do
    pipe_through :api

    get "/healthz", HealthController, :index
  end
end
