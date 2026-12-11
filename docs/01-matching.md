# 1. Pattern matching and guards

Read [Matching.parse/1](../lib/learn_elixir/lessons/matching.ex) and run
`mix lesson matching`.

A pattern describes the shape of a value. In `{:submit, id, text}`, the
first element must be the atom `:submit`; the other two bind to parts of
the tuple. A guard after `when` adds checks that aren't structural. Elixir
uses the first clause whose pattern and guard both match. The last clause's
`_` accepts and discards anything the earlier clauses didn't handle.

Try it in `iex -S mix`:

```elixir
alias LearnElixir.Lessons.Matching
{:ok, job} = Matching.parse({:submit, 1, "hi"})
job.text
Matching.parse({:submit, -1, "hi"})
Matching.parse({:quit})
```

The first two commands produce and inspect a job; the last two return
different error atoms. Try removing the guard and predict which errors change.
