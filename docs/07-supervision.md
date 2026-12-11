# 7. Supervision and restarts

Run `mix lesson showcase`. Read the crash sequence in
[Showcase.run/0](../lib/learn_elixir/showcase.ex) and the boot-time tree in
[Application.start/2](../lib/learn_elixir/application.ex).

A **supervisor** links to its children and applies a restart policy when
one exits. Our dynamic supervisor uses `:one_for_one`: only the crashed
queue restarts. The demo uses a **monitor** to observe the original
process's exit without sharing its fate. Check that the original PID
is gone, the new one serves the same logical name, and the sibling PID
and pending job stay intact.

The dynamic supervisor allows ten restarts in five seconds so you can
repeat the crash exercise a few times in one session without affecting
other queues. This is a shared budget, not a guarantee of indefinite
isolation: exceeding it takes down the dynamic supervisor and its children.
The root supervisor starts a new, empty dynamic supervisor; it does not
recreate queues that were started dynamically.

The expected error log isn't a success signal by itself. The empty
replacement shows the limit of “let it crash”: starting clean can restore
availability, but it doesn't recover in-memory state. A real job system
would need persistence and explicit delivery/retry semantics.
