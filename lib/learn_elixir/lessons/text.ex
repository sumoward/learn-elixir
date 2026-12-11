defmodule LearnElixir.Lessons.Text do
  @moduledoc """
  Compares three ways to process collections: recursion, eager enumeration
  and lazy streams. Each pipeline transforms data without changing the original.
  """

  @word_pattern ~r/(?:\p{L}\p{M}*|\p{N})+/u

  @doc """
  Normalizes and counts words made of letters and numbers. Combining marks
  can extend letters but not numbers. The pipe supplies the first argument of the
  next call, and the final value is returned implicitly.

  Tokenization is simplified for this lesson and does not implement the full
  Unicode word-boundary rules (UAX #29).

      iex> text = "OTP, OTP!"
      iex> LearnElixir.Lessons.Text.frequencies(text)
      %{"otp" => 2}
      iex> text
      "OTP, OTP!"

      iex> LearnElixir.Lessons.Text.frequencies("I ❤️ Elixir")
      %{"elixir" => 1, "i" => 1}

      iex> LearnElixir.Lessons.Text.frequencies("1️⃣First first")
      %{"1" => 1, "first" => 2}

      iex> LearnElixir.Lessons.Text.frequencies("Café CAFE\u0301 42")
      %{"42" => 1, "café" => 2}

      iex> LearnElixir.Lessons.Text.frequencies("नमस्ते नमस्ते")
      %{"नमस्ते" => 2}

      iex> LearnElixir.Lessons.Text.frequencies("ΦΩΣ φως")
      %{"φως" => 2}

      iex> LearnElixir.Lessons.Text.frequencies("ΦΩΣ.ΦΩΣ")
      %{"φως" => 2}
  """
  def frequencies(text) do
    text
    |> words()
    |> Enum.frequencies_by(fn word ->
      word |> String.downcase(:greek) |> String.normalize(:nfc)
    end)
  end

  defp words(text), do: for([word] <- Regex.scan(@word_pattern, text), do: word)

  @doc """
  Counts the items in a list using a tail-recursive accumulator.
  Use `length/1` in ordinary code; this version shows the base and recursive cases.

      iex> LearnElixir.Lessons.Text.count([:one, :two, :three])
      3
      iex> LearnElixir.Lessons.Text.count([])
      0
  """
  def count(items), do: count(items, 0)

  defp count([], total), do: total
  defp count([_head | tail], total), do: count(tail, total + 1)

  @doc """
  Takes a bounded prefix of an infinite, lazy stream of job IDs.

      iex> LearnElixir.Lessons.Text.ids(4)
      [1, 2, 3, 4]
  """
  def ids(amount) when is_integer(amount) and amount >= 0 do
    1
    |> Stream.iterate(&(&1 + 1))
    |> Enum.take(amount)
  end
end
