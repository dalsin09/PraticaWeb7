defmodule Rumbl.MultimediaTest do
  use ExUnit.Case, async: true

  alias Rumbl.Multimedia
  alias Rumbl.Multimedia.Video

  test "list_videos/0 retorna structs %Video{}" do
    assert [%Video{id: "1"}, %Video{id: "2"}] = Multimedia.list_videos()
  end

  test "get_video/1" do
    assert %Video{title: "Phoenix 1.8 Features"} = Multimedia.get_video("2")
    assert Multimedia.get_video("999") == nil
  end
end
