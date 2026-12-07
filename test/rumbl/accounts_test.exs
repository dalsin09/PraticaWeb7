defmodule Rumbl.AccountsTest do
  use Rumbl.DataCase, async: true

  alias Rumbl.Accounts
  alias Rumbl.Accounts.User

  @valid_attrs %{name: "José", username: "josevalim"}

  describe "User.changeset/2" do
    test "aceita username com letras, números e underline" do
      assert Accounts.change_user(%User{}, %{name: "Test", username: "user_123"}).valid?
    end

    test "rejeita username com caracteres especiais" do
      changeset = Accounts.change_user(%User{}, %{name: "Test", username: "user@invalid!"})

      refute changeset.valid?

      assert %{username: ["must contain only letters, numbers and underscores"]} =
               errors_on(changeset)
    end

    test "rejeita username com espaço" do
      changeset = Accounts.change_user(%User{}, %{name: "Test", username: "jose valim"})
      refute changeset.valid?
    end

    test "exige name e username" do
      changeset = Accounts.change_user(%User{}, %{})

      assert %{name: ["can't be blank"], username: ["can't be blank"]} = errors_on(changeset)
    end

    test "ignora campos não permitidos pelo cast" do
      changeset = Accounts.change_user(%User{}, Map.put(@valid_attrs, :admin, true))
      refute Map.has_key?(changeset.changes, :admin)
    end
  end

  describe "CRUD" do
    test "create_user/1 persiste o usuário" do
      assert {:ok, %User{id: id}} = Accounts.create_user(@valid_attrs)
      assert %User{username: "josevalim"} = Accounts.get_user!(id)
    end

    test "create_user/1 rejeita username duplicado" do
      {:ok, _} = Accounts.create_user(@valid_attrs)
      assert {:error, changeset} = Accounts.create_user(@valid_attrs)
      assert %{username: ["has already been taken"]} = errors_on(changeset)
    end

    test "update_user/2 altera o registro no banco" do
      {:ok, user} = Accounts.create_user(@valid_attrs)
      assert {:ok, _} = Accounts.update_user(user, %{name: "José Valim"})
      assert Accounts.get_user!(user.id).name == "José Valim"
    end

    test "update_user/2 com dados inválidos não altera o registro" do
      {:ok, user} = Accounts.create_user(@valid_attrs)
      assert {:error, _} = Accounts.update_user(user, %{username: "jose valim"})
      assert Accounts.get_user!(user.id).username == "josevalim"
    end

    test "delete_user/1 remove o registro do banco" do
      {:ok, user} = Accounts.create_user(@valid_attrs)
      assert {:ok, _} = Accounts.delete_user(user)
      assert Accounts.get_user(user.id) == nil
    end
  end
end
