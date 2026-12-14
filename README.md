# Learn Elixir: a little job queue

[![CI](https://github.com/sumoward/learn-elixir/actions/workflows/ci.yml/badge.svg)](https://github.com/sumoward/learn-elixir/actions/workflows/ci.yml) [![Elixir](https://img.shields.io/badge/Elixir-OTP-4e2a8e.svg)](mix.exs) [![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

Give two queues some text jobs, count words concurrently, then crash one queue
on purpose. Its supervisor replaces the failed process under the same name
while the other queue keeps working. It's one small Mix app with no external
dependencies.

**Elixir** is a functional language: functions transform immutable values.
The **BEAM** (the Erlang VM) schedules lightweight processes that communicate
through messages rather than sharing mutable state. **OTP** provides libraries
and conventions such as servers that own state and supervisors that restart
failed children. **Mix** builds and tests the app; **IEx** is the interactive shell.

## Clone and run

Use Elixir 1.20.x with a compatible Erlang/OTP release. This project is tested
with **Elixir 1.20.5 and OTP 29.2**. Install both using the
[official installation guide](https://elixir-lang.org/install.html) or
a version manager such as [asdf](https://asdf-vm.com/):

```sh
asdf plugin add erlang
asdf plugin add elixir
asdf install erlang 29.2
asdf install elixir 1.20.5-otp-29
```

Add the plugins only once. The Erlang plugin may require
[system build dependencies](https://github.com/asdf-vm/asdf-erlang#before-asdf-install).
On macOS, `brew install elixir` also installs a compatible Erlang.
On Linux, check that your `apt` source offers the required versions before
using `apt install elixir`; Ubuntu 22.04's stock package is too old.

```sh
git clone https://github.com/sumoward/learn-elixir.git
cd learn-elixir
# If you used asdf, activate the installed versions for this checkout:
# asdf set erlang 29.2
# asdf set elixir 1.20.5-otp-29
elixir --version
mix --version
mix deps.get
mix test
mix lesson showcase
```

The OTP error log is intentional. Look for **Same name, new PID**,
**Replacement queue starts empty**, and **Sibling keeps its PID: true**.
A restart restores the process, not the lost in-memory jobs.

## Learning path

| Lesson | Try it |
| --- | --- |
| 1. [Pattern matching and guards](docs/01-matching.md) | `mix lesson matching` |
| 2. [Pipes and immutable data](docs/02-pipes.md) | `mix lesson text` |
| 3. [Recursion, Enum and Stream](docs/03-collections.md) | `mix lesson text` |
| 4. [Structs, protocols and behaviours](docs/04-data.md) | `mix lesson data` |
| 5. [Processes and mailboxes](docs/05-processes.md) | `mix lesson mailbox` |
| 6. [GenServer and process state](docs/06-genserver.md) | `iex -S mix` |
| 7. [Supervision and restarts](docs/07-supervision.md) | `mix lesson showcase` |
| 8. [Concurrent jobs with Task](docs/08-tasks.md) | `mix lesson showcase` |
| 9. [Registry and DynamicSupervisor](docs/09-naming.md) | `mix lesson showcase` |
| 10. [Macros and quoted syntax](docs/10-macros.md) | `mix lesson macros` |

Start `iex -S mix` for an Elixir shell with the application running:

```elixir
LearnElixir.hello()
h LearnElixir.Queue
alias LearnElixir.{Batch, Job, Queue}
{:ok, _pid} = Queue.start(:reading)
:ok = Queue.push(:reading, Job.new(1, "Hello Elixir, hello BEAM"))
Queue.drain(:reading) |> Batch.run()
# [{:ok, {1, %{"beam" => 1, "elixir" => 1, "hello" => 2}}}]
Queue.stop(:reading)
```

The queue owns state; the batch does the work in short-lived tasks outside the
queue. Nothing here provides persistence, retry, delivery guarantees, or
distribution. Try writing a different processor or adding a second queue to
see where those responsibilities meet.

## Build checks

```sh
mix format --check-formatted
mix compile --warnings-as-errors
mix test
```

ExUnit tests the queue and demos. It also runs the `iex>` examples in the
module docs as doctests, so you can read and execute the same examples.

## Documentation

- [Project wiki](https://github.com/sumoward/learn-elixir/wiki)
- [Contributing](CONTRIBUTING.md)
- [Security policy](SECURITY.md)
- [Code of Conduct](CODE_OF_CONDUCT.md)

## Licence

MIT — see [LICENSE](LICENSE).
