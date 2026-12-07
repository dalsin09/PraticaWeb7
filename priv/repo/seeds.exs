# Script para popular o banco de dados. Execute com:
#
#     mix run priv/repo/seeds.exs

alias Rumbl.Repo
alias Rumbl.Accounts.User

for attrs <- [
      %{name: "José", username: "josevalim"},
      %{name: "Bruce", username: "redrapids"},
      %{name: "Chris", username: "chrismccord"}
    ] do
  unless Repo.get_by(User, username: attrs.username) do
    %User{}
    |> User.changeset(attrs)
    |> Repo.insert!()
  end
end
