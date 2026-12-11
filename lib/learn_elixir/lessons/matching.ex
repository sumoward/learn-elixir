defmodule LearnElixir.Lessons.Matching do
  @moduledoc """
  Function clauses run top-to-bottom. A pattern pulls values out of a shape;
  a guard narrows the values that match. Tagging success and failure makes
  both outcomes explicit without throwing exceptions for ordinary bad input.
  """

  @doc """
  Reads a submit command, returning a tagged job or validation error.

      iex> LearnElixir.Lessons.Matching.parse({:submit, 5, "Run me"})
      {:ok, %LearnElixir.Job{id: 5, text: "Run me"}}
      iex> LearnElixir.Lessons.Matching.parse({:submit, 0, "Run me"})
      {:error, :invalid_job}
      iex> LearnElixir.Lessons.Matching.parse(:start)
      {:error, :unknown_command}
  """
  def parse({:submit, id, text}) when is_integer(id) and id > 0 and is_binary(text),
    do: {:ok, LearnElixir.Job.new(id, text)}

  def parse({:submit, _, _}), do: {:error, :invalid_job}
  def parse(_), do: {:error, :unknown_command}
end
