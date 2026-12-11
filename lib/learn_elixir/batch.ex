defmodule LearnElixir.Batch do
  @moduledoc """
  Processes jobs concurrently, independently of where they were queued.

  `Task.async_stream/3` yields tagged results in input order by default, even
  if tasks finish out of order. Tasks are linked; an unexpected crash can
  also terminate the caller. This demo uses a pure processor and isn't a
  durable or fault-isolated job execution service.
  """

  alias LearnElixir.{Job, WordCount}

  @doc """
  Runs at most `limit` tasks at a time and collects their results.

      iex> jobs = [LearnElixir.Job.new(1, "Hi hi"), LearnElixir.Job.new(2, "Bye")]
      iex> LearnElixir.Batch.run(jobs, LearnElixir.WordCount, 2)
      [{:ok, {1, %{"hi" => 2}}}, {:ok, {2, %{"bye" => 1}}}]
  """
  def run(jobs, processor \\ WordCount, limit \\ System.schedulers_online()) do
    jobs
    |> Task.async_stream(
      fn %Job{id: id} = job -> {id, processor.run(job)} end,
      max_concurrency: limit
    )
    |> Enum.to_list()
  end
end
