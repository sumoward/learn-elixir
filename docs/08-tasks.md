# 8. Concurrent jobs with Task

Read [Batch.run/3](../lib/learn_elixir/batch.ex). Run `mix lesson showcase`
or try this in IEx:

```elixir
alias LearnElixir.{Batch, Job, WordCount}
jobs = [Job.new(1, "A A"), Job.new(2, "B")]
Batch.run(jobs, WordCount, 2)
# [{:ok, {1, %{"a" => 2}}}, {:ok, {2, %{"b" => 1}}}]
```

A **Task** is a process that performs a short-lived computation.
`Task.async_stream/3` gives you a stream of task results that starts work
when consumed. The concurrency limit bounds the number of active tasks;
the default ordering preserves the input order even if tasks finish out
of order. The demo doesn't claim a speedup for such small jobs.

Jobs are drained before processing, so the queue can accept other messages
while the batch runs. Tasks are linked to the caller; an unexpected task
failure can bring down the caller. For isolation you'd design an explicit
error policy and consider supervised, unlinked tasks.
