# 6. GenServer and process state

Follow [Queue](../lib/learn_elixir/queue.ex) and try this with
`iex -S mix`:

```elixir
alias LearnElixir.{Job, Queue}
{:ok, _pid} = Queue.start(:practice)
:ok = Queue.push(:practice, Job.new(1, "first"))
:ok = Queue.push(:practice, Job.new(2, "second"))
Enum.map(Queue.drain(:practice), & &1.id)
# [1, 2]
Queue.drain(:practice)
# []
Queue.stop(:practice)
```

A **GenServer** is a process that handles messages using callbacks.
`init/1` sets the starting state. `GenServer.call/2` waits for the
response from `handle_call/3`. The callback returns both the reply and
the next state as `{:reply, reply, next_state}`. The server owns that state;
this is not shared mutable memory. A `cast` requests work asynchronously
without waiting for a reply.

Draining returns the old contents and installs an empty queue in one
callback. What could happen if those were two separate calls and another
process enqueued a job between them?
