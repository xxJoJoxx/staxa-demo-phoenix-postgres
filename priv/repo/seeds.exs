alias StaxaDemo.Repo
alias StaxaDemo.Contacts.Contact

# Only seed if no contacts exist (idempotent)
if Repo.aggregate(Contact, :count) == 0 do
  Repo.insert!(%Contact{
    name: "Alice Johnson",
    email: "alice@example.com",
    phone: "555-0101",
    notes: "Met at the Phoenix conference"
  })

  Repo.insert!(%Contact{
    name: "Bob Smith",
    email: "bob@example.com",
    phone: "555-0102",
    notes: "Works on the Elixir team"
  })

  Repo.insert!(%Contact{
    name: "Carol Williams",
    email: "carol@example.com",
    phone: "555-0103",
    notes: "Database consultant"
  })

  IO.puts("Seeded 3 sample contacts")
else
  IO.puts("Contacts already exist, skipping seed")
end
