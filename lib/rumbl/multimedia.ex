defmodule Rumbl.Multimedia do
  @moduledoc """
  The Multimedia context.

  API pública para gerenciamento e busca de vídeos (dados estáticos em memória).
  """

  alias Rumbl.Multimedia.Video

  def list_videos do
    [
      %Video{id: "1", title: "Elixir Conf Keynote", url: "https://www.youtube.com/@ElixirConf"},
      %Video{id: "2", title: "Phoenix 1.8 Features", url: "https://www.phoenixframework.org/blog"}
    ]
  end

  def get_video(id) do
    Enum.find(list_videos(), fn video -> video.id == id end)
  end
end
