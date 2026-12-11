defmodule LearnElixir do
  @moduledoc """
  An in-memory job-queue playground for learning Elixir and OTP.

  `LearnElixir.Queue` owns pending jobs, and `LearnElixir.Batch` processes them
  concurrently. Start with `mix lesson showcase` or use the modules from IEx.
  """

  @doc """
  Returns the greeting used in the IEx warm-up.

  ## Examples

      iex> LearnElixir.hello()
      :world

  """
  def hello do
    :world
  end
end
