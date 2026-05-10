defmodule AgendaCli.Contacts do

  def add(contacts, attrs) do
    new_contact = %{
      id:      :os.system_time(:millisecond),
      name:    attrs[:name],
      company: attrs[:company],
      phone:   attrs[:phone],
      email:   attrs[:email]
    }
    contacts ++ [new_contact]
  end

  def delete(contacts, id) do
    Enum.reject(contacts, fn c -> c.id == id end)
  end

  def edit(contacts, id, attrs) do
    Enum.map(contacts, fn c ->
      if c.id == id do
        c
        |> maybe_update(:name, attrs[:name])
        |> maybe_update(:company, attrs[:company])
        |> maybe_update(:phone, attrs[:phone])
        |> maybe_update(:email, attrs[:email])
      else
        c
      end
    end)
  end

  def show(contacts, id) do
    Enum.find(contacts, fn c -> c.id == id end)
  end

  def list(contacts) do
    contacts
  end

  def search(contacts, {:name, value}) do
    value = String.downcase(value)
    Enum.filter(contacts, fn c ->
      c.name |> String.downcase() |> String.contains?(value)
    end)
  end

  def search(contacts, {:phone, value}) do
    Enum.filter(contacts, fn c ->
      String.contains?(c.phone, value)
    end)
  end

  def search(contacts, {:email, value}) do
    value = String.downcase(value)
    Enum.filter(contacts, fn c ->
      c.email |> String.downcase() |> String.contains?(value)
    end)
  end

  defp maybe_update(contact, _field, nil), do: contact
  defp maybe_update(contact, field, value) do
    Map.put(contact, field, value)
  end

end
