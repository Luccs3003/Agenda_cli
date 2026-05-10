# Agenda CLI

Aplicação de linha de comando (CLI) para gerenciamento de uma agenda de contatos pessoais, desenvolvida em Elixir com paradigma funcional.

## Requisitos

- Elixir 1.14 ou superior
- Mix (já incluído com o Elixir)

## Instalação

Clone o repositório:

```bash
git clone https://github.com/seu-usuario/agenda_cli.git
cd agenda_cli
```

Instale as dependências:

```bash
mix deps.get
```

## Como executar

```bash
mix run -e "AgendaCli.main([])"
```

## Comandos disponíveis

| Comando | Exemplo | Descrição |
|---|---|---|
| add | add --name Ana Lima --company Acme --phone 85912345678 --email ana@acme.com | Adiciona um novo contato |
| edit | edit 123 --phone 85912341234 | Edita campos de um contato existente |
| del | del 123 | Remove um contato pelo ID |
| show | show 123 | Exibe todos os dados de um contato |
| list | list | Lista todos os contatos |
| search | search --name ana | Busca contatos por nome, telefone ou email |
| exit | exit | Encerra a aplicação |

## Busca

O comando search aceita três flags:

```bash
search --name ana
search --phone 85
search --email gmail
```

A busca é parcial e case-insensitive.

## Persistência

Os contatos são salvos automaticamente no arquivo `contacts.json` na raiz do projeto a cada operação de escrita.

## Arquitetura

O projeto é organizado em três módulos:

- `AgendaCli` — ponto de entrada, loop interativo e parse de comandos
- `AgendaCli.Contacts` — funções puras de manipulação da lista de contatos
- `AgendaCli.Store` — leitura e escrita do arquivo JSON

## Tecnologias

- Elixir
- Mix
- Jason (serialização JSON)