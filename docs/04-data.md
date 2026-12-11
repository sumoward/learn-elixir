# 4. Structs, protocols and behaviours

Read [Job](../lib/learn_elixir/job.ex), [Processor](../lib/learn_elixir/processor.ex)
and [WordCount](../lib/learn_elixir/word_count.ex); run `mix lesson data`.

- A **struct** is a map with named fields and a module tag. A function can
  match on `%Job{}` to accept only jobs.
- A **protocol** offers a common operation with type-specific implementations.
  String interpolation calls the `String.Chars` protocol; the job's
  implementation prints its ID.
- A **behaviour** specifies callbacks for other modules to implement.
  `Batch.run/3` receives a processor module explicitly and calls its
  `run/1` callback. The VM doesn't infer the processor from the job.

```elixir
job = LearnElixir.Job.new(5, "hey hey")
"Running #{job}"
LearnElixir.WordCount.run(job)
```

Try implementing a second processor that returns the job's character count.
Call `LearnElixir.Batch.run([job], YourProcessor, 1)` to swap it in.
