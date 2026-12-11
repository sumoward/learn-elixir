defmodule LearnElixirTest do
  use ExUnit.Case
  doctest LearnElixir
  doctest LearnElixir.Batch
  doctest LearnElixir.Job
  doctest LearnElixir.Lessons.Macros
  doctest LearnElixir.Lessons.Mailbox
  doctest LearnElixir.Lessons.Matching
  doctest LearnElixir.Lessons.Text
  doctest LearnElixir.Queue
  doctest LearnElixir.WordCount

  test "greets the world" do
    assert LearnElixir.hello() == :world
  end
end
