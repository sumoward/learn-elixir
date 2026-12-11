defmodule LearnElixir.Lessons.Mailbox do
  @moduledoc """
  BEAM processes have their own mailboxes. A process can send a message
  without waiting for a reply; a receiver uses patterns to select messages
  it understands. This round trip uses an isolated mailbox for the exchange.
  """

  @doc """
  Echoes a value through a one-shot process.

      iex> LearnElixir.Lessons.Mailbox.echo("hello")
      {:ok, "hello"}
  """
  def echo(value) do
    Task.async(fn -> round_trip(value) end) |> Task.await()
  end

  defp round_trip(value) do
    ref = make_ref()

    worker =
      spawn(fn ->
        receive do
          {:echo, from, token, payload} -> send(from, {token, payload})
        end
      end)

    send(worker, {:echo, self(), ref, value})

    receive do
      {^ref, reply} -> {:ok, reply}
    after
      1_000 ->
        Process.exit(worker, :kill)
        {:error, :timeout}
    end
  end
end
