# 5. Processes and mailboxes

Read [Mailbox.echo/1](../lib/learn_elixir/lessons/mailbox.ex) and run
`mix lesson mailbox`.

A BEAM process has a PID, its own state and a mailbox. `spawn/1` starts
an independent process and returns its PID. `send/2` puts a message in
the destination's mailbox; it doesn't wait for an answer. `receive` scans
for a matching message and can time out. The pin `^` matches an existing
reference rather than rebinding it, so another message cannot satisfy
this request.

In IEx, try a one-way message first:

```elixir
caller = self()
spawn(fn -> send(caller, {:hello, self()}) end)
flush()
LearnElixir.Lessons.Mailbox.echo(:hello)
```

The round-trip demo uses a short-lived Task as the caller so the exchange
has its own mailbox. Inside it, the worker receives one message, sends
one reply and exits. Try sending the worker a different message shape
in the source and see the timeout.
