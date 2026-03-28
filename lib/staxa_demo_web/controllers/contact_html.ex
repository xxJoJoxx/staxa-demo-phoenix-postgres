defmodule StaxaDemoWeb.ContactHTML do
  use StaxaDemoWeb, :html

  embed_templates "contact_html/*"

  attr :changeset, Ecto.Changeset, required: true
  attr :action, :string, required: true
  attr :method, :string, default: "post"

  def contact_form(assigns) do
    ~H"""
    <.form :let={f} for={@changeset} action={@action} method={@method} class="contact-form">
      <div class="form-group">
        <label for="contact_name">Name *</label>
        <input type="text" name="contact[name]" id="contact_name" value={Phoenix.HTML.Form.input_value(f, :name)} required />
        <%= for msg <- get_errors(@changeset, :name) do %>
          <span class="error"><%= msg %></span>
        <% end %>
      </div>

      <div class="form-group">
        <label for="contact_email">Email *</label>
        <input type="email" name="contact[email]" id="contact_email" value={Phoenix.HTML.Form.input_value(f, :email)} required />
        <%= for msg <- get_errors(@changeset, :email) do %>
          <span class="error"><%= msg %></span>
        <% end %>
      </div>

      <div class="form-group">
        <label for="contact_phone">Phone</label>
        <input type="text" name="contact[phone]" id="contact_phone" value={Phoenix.HTML.Form.input_value(f, :phone)} />
      </div>

      <div class="form-group">
        <label for="contact_notes">Notes</label>
        <textarea name="contact[notes]" id="contact_notes" rows="4"><%= Phoenix.HTML.Form.input_value(f, :notes) %></textarea>
      </div>

      <button type="submit" class="btn btn-primary">Save Contact</button>
    </.form>
    """
  end

  defp get_errors(%Ecto.Changeset{} = changeset, field) do
    changeset.errors
    |> Keyword.get_values(field)
    |> Enum.map(fn {msg, _opts} -> msg end)
  end

  defp get_errors(_changeset, _field), do: []
end
