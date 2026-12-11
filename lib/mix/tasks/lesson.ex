defmodule Mix.Tasks.Lesson do
  use Mix.Task

  alias LearnElixir.{Job, Showcase, WordCount}
  alias LearnElixir.Lessons.{Mailbox, Matching, Text}

  require LearnElixir.Lessons.Macros, as: Macros

  @shortdoc "Runs an interactive-learning example from the command line"
  @requirements ["app.config"]
  @moduledoc """
  Run one of the demos:

      mix lesson matching
      mix lesson text
      mix lesson data
      mix lesson mailbox
      mix lesson macros
      mix lesson showcase

  The showcase covers queues, supervision, naming, and concurrent tasks.
  """

  @impl Mix.Task
  def run(["matching"]) do
    IO.inspect(Matching.parse({:submit, 1, "Hello"}), label: "Valid command")
    IO.inspect(Matching.parse({:submit, 0, "Hello"}), label: "Guard rejected the ID")
  end

  def run(["text"]) do
    text = "Elixir, ELIXIR! OTP"
    IO.inspect(Text.frequencies(text), label: "Normalized word counts")
    IO.inspect(text, label: "Original text is unchanged")
    ids = Text.ids(4)
    IO.inspect(ids, label: "Only four IDs taken from an infinite stream")
    IO.inspect(Text.count(ids), label: "IDs counted recursively")
  end

  def run(["data"]) do
    job = Job.new(1, "BEAM beam")
    IO.inspect(job, label: "Job struct")
    IO.puts("String.Chars protocol renders #{job}")
    IO.inspect(WordCount.run(job), label: "WordCount implements the Processor behaviour")
  end

  def run(["mailbox"]) do
    IO.inspect(Mailbox.echo("hello from the caller"), label: "Reply from a spawned process")
  end

  def run(["macros"]) do
    IO.inspect(Macros.when_empty([], do: :wake_worker), label: "Empty list runs the block")

    IO.inspect(Macros.when_empty([:job], do: raise("unreachable")),
      label: "Nonempty list skips it"
    )
  end

  def run(["showcase"]) do
    Mix.Task.run("app.start")
    Showcase.run()
  end

  def run([]), do: Mix.Task.run("help", ["lesson"])

  def run(args), do: Mix.raise("Unknown lesson #{inspect(args)}; see mix help lesson")
end
