defmodule AgendaCli do

  def main(_args) do
    IO.puts("""
    📋 Agenda de Contatos CLI
    -------------------------
    add --name <nome> --company <empresa> --phone <telefone> --email <email>
    edit <id> --name <nome> --company <empresa> --phone <telefone> --email <email>
    del <id>
    show <id>
    list
    search --name <nome> | --phone <telefone> | --email <email>
    exit
    """)

    contacts = AgendaCli.Store.load()
    loop(contacts)
  end

  defp loop(contacts) do
    input = IO.gets("agenda> ") |> String.trim()

    case parse(input) do
      {:add, attrs} ->
        updated = AgendaCli.Contacts.add(contacts, attrs)
        AgendaCli.Store.save(updated)
        IO.puts("Contato adicionado com sucesso!")
        loop(updated)

      {:del, id} ->
        updated = AgendaCli.Contacts.delete(contacts, id)
        AgendaCli.Store.save(updated)
        IO.puts("Contato removido com sucesso!")
        loop(updated)

      {:show, id} ->
        case AgendaCli.Contacts.show(contacts, id) do
          nil -> IO.puts("Contato não encontrado.")
          c   -> print_contato(c)
        end
        loop(contacts)

      {:edit, id, attrs} ->
        updated = AgendaCli.Contacts.edit(contacts, id, attrs)
        AgendaCli.Store.save(updated)
        IO.puts("Contato editado com sucesso!")
        loop(updated)

      :list ->
        case contacts do
          [] -> IO.puts("Nenhum contato cadastrado.")
          _  -> Enum.each(contacts, &print_contato/1)
        end
        loop(contacts)

      {:search, flag} ->
        results = AgendaCli.Contacts.search(contacts, flag)
        case results do
          [] -> IO.puts("Nenhum contato encontrado.")
          _  -> Enum.each(results, &print_contato/1)
        end
        loop(contacts)

      :exit ->
        IO.puts("Até mais!")

      :unknown ->
        IO.puts("Comando inválido. Tente novamente.")
        loop(contacts)
    end
  end

  defp parse("add " <> resto),    do: {:add, parse_flags(String.split(resto, " ", trim: true))}
  defp parse("del " <> id),       do: {:del, parse_id(id)}
  defp parse("show " <> id),      do: {:show, parse_id(id)}
  defp parse("edit " <> resto) do
    [id | flags] = String.split(resto, " ", trim: true)
    {:edit, parse_id(id), parse_flags(flags)}
  end
  defp parse("list"),              do: :list
  defp parse("search " <> resto)  do
    case parse_search(String.split(resto, " ", trim: true)) do
      nil  -> :unknown
      flag -> {:search, flag}
    end
  end
  defp parse("exit"),              do: :exit
  defp parse(_),                   do: :unknown

  defp parse_id(str) do
    str |> String.trim() |> String.to_integer()
  end

  defp parse_flags(args), do: parse_flags(args, [])
  defp parse_flags([], acc), do: acc
  defp parse_flags(["--name" | resto], acc) do
    {valor, restante} = pega_valor(resto)
    parse_flags(restante, Keyword.put(acc, :name, valor))
  end
  defp parse_flags(["--company" | resto], acc) do
    {valor, restante} = pega_valor(resto)
    parse_flags(restante, Keyword.put(acc, :company, valor))
  end
  defp parse_flags(["--phone" | resto], acc) do
    {valor, restante} = pega_valor(resto)
    parse_flags(restante, Keyword.put(acc, :phone, valor))
  end
  defp parse_flags(["--email" | resto], acc) do
    {valor, restante} = pega_valor(resto)
    parse_flags(restante, Keyword.put(acc, :email, valor))
  end
  defp parse_flags([_ | resto], acc), do: parse_flags(resto, acc)

  defp pega_valor(args) do
    {valores, restante} = Enum.split_while(args, fn a ->
      not String.starts_with?(a, "--")
    end)
    {Enum.join(valores, " "), restante}
  end

  defp parse_search(["--name", valor | _]),  do: {:name, valor}
  defp parse_search(["--phone", valor | _]), do: {:phone, valor}
  defp parse_search(["--email", valor | _]), do: {:email, valor}
  defp parse_search(_),                      do: nil

  defp print_contato(c) do
    IO.puts("─────────────────────────")
    IO.puts("ID:       #{c.id}")
    IO.puts("Nome:     #{c.name}")
    IO.puts("Empresa:  #{c.company}")
    IO.puts("Telefone: #{c.phone}")
    IO.puts("Email:    #{c.email}")
    IO.puts("─────────────────────────")
  end

end
