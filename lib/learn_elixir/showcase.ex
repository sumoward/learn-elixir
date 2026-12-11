defmodule LearnElixir.Showcase do
  @moduledoc """
  Connects the lessons in one demo: validate commands, queue jobs by name,
  count words concurrently, then deliberately crash one queue.
  """

  alias LearnElixir.{Batch, Job, Queue, WordCount}
  alias LearnElixir.Lessons.Matching

  @doc "Runs the demo and prints each step, including the expected restart."
  def run do
    primary = {:primary, make_ref()}
    secondary = {:secondary, make_ref()}
    {:ok, before_crash} = Queue.start(primary)
    {:ok, sibling} = Queue.start(secondary)

    try do
      for {id, text} <- [{1, "Hello, BEAM hello!"}, {2, "OTP makes OTP approachable"}] do
        {:ok, job} = Matching.parse({:submit, id, text})
        :ok = Queue.push(primary, job)
        IO.puts("Submitted #{job} to the primary queue")
      end

      primary
      |> Queue.drain()
      |> Batch.run(WordCount, 2)
      |> IO.inspect(label: "Results in submission order (at most two concurrent tasks)")

      :ok = Queue.push(primary, Job.new(3, "This pending job will be lost"))
      :ok = Queue.push(secondary, Job.new(4, "This sibling job survives"))
      monitor = Process.monitor(before_crash)
      IO.puts("Crashing the primary queue deliberately (expect an OTP error log)")
      :ok = Queue.crash(primary)

      receive do
        {:DOWN, ^monitor, :process, ^before_crash, reason} ->
          IO.inspect(reason, label: "Crash reason")
      after
        5_000 -> raise "primary queue did not shut down"
      end

      {:ok, replacement} = Queue.await_replacement(primary, before_crash)
      IO.puts("Same name, new PID: #{inspect(before_crash)} -> #{inspect(replacement)}")
      IO.inspect(Queue.drain(primary), label: "Replacement queue starts empty")
      IO.puts("Sibling keeps its PID: #{Queue.whereis(secondary) == sibling}")
      IO.inspect(Enum.map(Queue.drain(secondary), & &1.id), label: "Pending sibling job IDs")
      :ok
    after
      Queue.stop(primary)
      Queue.stop(secondary)
    end
  end
end
