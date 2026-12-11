defmodule LearnElixir.Lessons.Macros do
  @moduledoc """
  A macro receives syntax, not the evaluated result of its arguments.
  `quote` builds syntax, and `unquote` inserts the caller's expression into it.
  Use a regular function when you don't need to control evaluation.
  """

  @doc """
  Runs its block only when the supplied list is empty, illustrating how a
  macro can control when (or whether) its arguments are evaluated.

      iex> require LearnElixir.Lessons.Macros, as: Macros
      iex> Macros.when_empty([], do: :wake_worker)
      :wake_worker
      iex> Macros.when_empty([:job], do: raise("not evaluated"))
      nil
  """
  defmacro when_empty(items, do: body) do
    quote do
      if unquote(items) == [] do
        unquote(body)
      end
    end
  end
end
