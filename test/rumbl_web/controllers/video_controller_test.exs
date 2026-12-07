defmodule RumblWeb.VideoControllerTest do
  use RumblWeb.ConnCase

  test "GET /videos lista todos os vídeos", %{conn: conn} do
    html = conn |> get(~p"/videos") |> html_response(200)
    assert html =~ "Todos os Vídeos"
    assert html =~ "Elixir Conf Keynote"
    assert html =~ "Phoenix 1.8 Features"
    assert html =~ ~s(href="/videos/1")
  end

  test "GET /videos/:id exibe um vídeo", %{conn: conn} do
    html = conn |> get(~p"/videos/1") |> html_response(200)
    assert html =~ "Vídeo 1"
    assert html =~ "Elixir Conf Keynote"
  end

  test "GET /videos/:id inexistente retorna 404", %{conn: conn} do
    assert conn |> get(~p"/videos/999") |> html_response(404) =~ "Not Found"
  end
end
