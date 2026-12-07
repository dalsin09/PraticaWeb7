defmodule RumblWeb.UserControllerTest do
  use RumblWeb.ConnCase

  alias Rumbl.Accounts

  setup do
    {:ok, user} = Accounts.create_user(%{name: "Bruce", username: "redrapids"})
    %{user: user}
  end

  test "GET /users lista os usuários com links de editar e deletar", %{conn: conn, user: user} do
    html = conn |> get(~p"/users") |> html_response(200)
    assert html =~ "Listing Users"
    assert html =~ "Bruce"
    assert html =~ ~s(href="/users/#{user.id}/edit")
    assert html =~ "Delete"
  end

  test "GET /users/:id", %{conn: conn, user: user} do
    assert conn |> get(~p"/users/#{user.id}") |> html_response(200) =~ "Bruce"
  end

  test "GET /users/new", %{conn: conn} do
    assert conn |> get(~p"/users/new") |> html_response(200) =~ "New User"
  end

  test "POST /users com dados válidos redireciona", %{conn: conn} do
    conn = post(conn, ~p"/users", user: %{name: "Jackie", username: "jackie"})
    assert redirected_to(conn) == ~p"/users"
    assert Phoenix.Flash.get(conn.assigns.flash, :info) == "Jackie created!"
  end

  test "POST /users com username contendo espaço exibe erro de formato", %{conn: conn} do
    html =
      conn
      |> post(~p"/users", user: %{name: "José", username: "jose valim"})
      |> html_response(200)

    assert html =~ "Oops, something went wrong!"
    assert html =~ "must contain only letters, numbers and underscores"
  end

  test "GET /users/:id/edit", %{conn: conn, user: user} do
    html = conn |> get(~p"/users/#{user.id}/edit") |> html_response(200)
    assert html =~ "Edit User"
    assert html =~ "redrapids"
  end

  test "PUT /users/:id atualiza no banco", %{conn: conn, user: user} do
    conn = put(conn, ~p"/users/#{user.id}", user: %{name: "Bruce Tate"})
    assert redirected_to(conn) == ~p"/users"
    assert Accounts.get_user!(user.id).name == "Bruce Tate"
  end

  test "PUT /users/:id com dados inválidos re-renderiza o formulário", %{conn: conn, user: user} do
    html =
      conn
      |> put(~p"/users/#{user.id}", user: %{username: "bruce tate"})
      |> html_response(200)

    assert html =~ "Edit User"
    assert html =~ "must contain only letters, numbers and underscores"
  end

  test "DELETE /users/:id remove do banco", %{conn: conn, user: user} do
    conn = delete(conn, ~p"/users/#{user.id}")
    assert redirected_to(conn) == ~p"/users"
    assert Accounts.get_user(user.id) == nil
  end
end
