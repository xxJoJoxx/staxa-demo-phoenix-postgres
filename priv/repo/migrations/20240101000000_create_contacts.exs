defmodule StaxaDemo.Repo.Migrations.CreateContacts do
  use Ecto.Migration

  def change do
    create table(:contacts) do
      add :name, :string, null: false
      add :email, :string, null: false
      add :phone, :string
      add :notes, :text

      timestamps(type: :utc_datetime)
    end
  end
end
