defmodule LearnElixir.Job do
  @moduledoc """
  A job is data: an ID and the text to process. A struct gives that map a name
  and a fixed set of fields; it doesn't enforce the fields' types at runtime.
  The type below documents the contract, while the constructor checks it.
  """

  @enforce_keys [:id, :text]
  defstruct [:id, :text]

  @type t :: %__MODULE__{id: pos_integer(), text: String.t()}

  @doc """
  Builds a job with a positive integer ID and binary text.

      iex> job = LearnElixir.Job.new(7, "hello BEAM")
      iex> job.text
      "hello BEAM"
      iex> to_string(job)
      "job #7"
  """
  @spec new(pos_integer(), String.t()) :: t()
  def new(id, text) when is_integer(id) and id > 0 and is_binary(text) do
    %__MODULE__{id: id, text: text}
  end
end

defimpl String.Chars, for: LearnElixir.Job do
  def to_string(%LearnElixir.Job{id: id}), do: "job ##{id}"
end
