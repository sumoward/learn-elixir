# 9. Registry and DynamicSupervisor

Read [Queue.start/1 and the via tuple](../lib/learn_elixir/queue.ex), then
run `mix lesson showcase`.

An OTP **Registry** maps terms such as `:named` to processes on this VM.
A `{:via, Registry, {registry, name}}` tuple tells GenServer to register
or resolve that name via the registry. Callers can use a stable name
rather than keeping a stale process ID after a restart.

A **DynamicSupervisor** adds children at runtime; their names don't have
to be known when the application starts. Start and stop one in IEx:

```elixir
alias LearnElixir.Queue
{:ok, pid} = Queue.start(:named)
Queue.whereis(:named) == pid
# true
Queue.start(:named)
# {:error, {:already_started, pid}} (with the actual PID)
Queue.stop(:named)
Queue.whereis(:named)
# nil
```

The root tree starts the registry before the dynamic supervisor.
With `:rest_for_one`, failure of the registry also replaces the supervisor,
so the tree doesn't keep queues whose registrations are gone.
