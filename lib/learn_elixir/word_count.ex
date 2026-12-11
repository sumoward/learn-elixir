defmodule LearnElixir.WordCount do
  @moduledoc """
  A processor that counts words, ignoring case and punctuation.
  """

  @behaviour LearnElixir.Processor

  alias LearnElixir.Job
  alias LearnElixir.Lessons.Text

  @doc """
  Returns a map from normalized word to count.

      iex> LearnElixir.WordCount.run(LearnElixir.Job.new(1, "Say hello, HELLO!"))
      %{"hello" => 2, "say" => 1}
  """
  @impl true
  def run(%Job{text: text}), do: Text.frequencies(text)
end
