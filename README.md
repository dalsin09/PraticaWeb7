# Rumbl

Atividade prática da Unidade 4.3 (INF321) — Persistência de Dados e Validações com Phoenix & Ecto.

* Usuários persistidos no PostgreSQL via Ecto (`Rumbl.Repo`, schema, migração e seeds).
* `User.changeset/2` com `validate_format/3`: o `username` aceita apenas letras, números e underlines (`~r/^[a-zA-Z0-9_]+$/`).
* Cadastro, edição (`UPDATE`) e remoção (`DELETE`) de usuários em `/users`.

O banco usa usuário/senha `postgres`/`postgres` em `localhost` (ver `config/dev.exs`).

To start your Phoenix server:

* Run `mix setup` to install and setup dependencies
* Start Phoenix endpoint with `mix phx.server` or inside IEx with `iex -S mix phx.server`

Now you can visit [`localhost:4000`](http://localhost:4000) from your browser.

Ready to run in production? Please [check our deployment guides](https://hexdocs.pm/phoenix/deployment.html).

## Learn more

* Official website: https://www.phoenixframework.org/
* Guides: https://hexdocs.pm/phoenix/overview.html
* Docs: https://hexdocs.pm/phoenix
* Forum: https://elixirforum.com/c/phoenix-forum
* Source: https://github.com/phoenixframework/phoenix
