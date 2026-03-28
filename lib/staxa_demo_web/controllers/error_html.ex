defmodule StaxaDemoWeb.ErrorHTML do
  use StaxaDemoWeb, :html

  def render(template, _assigns) do
    Phoenix.Controller.status_message_from_template(template)
  end
end
