defmodule StaxaDemo.Contacts do
  import Ecto.Query, warn: false
  alias StaxaDemo.Repo
  alias StaxaDemo.Contacts.Contact

  def list_contacts do
    Repo.all(from c in Contact, order_by: [asc: c.name])
  end

  def get_contact!(id), do: Repo.get!(Contact, id)

  def create_contact(attrs \\ %{}) do
    %Contact{}
    |> Contact.changeset(attrs)
    |> Repo.insert()
  end

  def update_contact(%Contact{} = contact, attrs) do
    contact
    |> Contact.changeset(attrs)
    |> Repo.update()
  end

  def delete_contact(%Contact{} = contact) do
    Repo.delete(contact)
  end

  def change_contact(%Contact{} = contact, attrs \\ %{}) do
    Contact.changeset(contact, attrs)
  end
end
