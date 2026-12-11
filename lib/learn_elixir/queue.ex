defmodule LearnElixir.Queue do
  @moduledoc """
  A named, in-memory FIFO backed by a GenServer. Each queue is an independent
  process; calls to one queue update its state one at a time.

  The Registry maps a name to the current PID. The DynamicSupervisor
  starts queues on demand and restarts a crashed queue under the same name.
  The replacement has empty state: supervision restores a process, not data.
  """

  use GenServer

  alias LearnElixir.Job

  @doc """
  Starts an empty, supervised queue under a unique name.

      iex> alias LearnElixir.{Job, Queue}
      iex> name = make_ref()
      iex> {:ok, _pid} = Queue.start(name)
      iex> Queue.push(name, Job.new(1, "hello"))
      :ok
      iex> [%Job{text: text}] = Queue.drain(name)
      iex> text
      "hello"
      iex> Queue.stop(name)
      :ok
  """
  def start(name),
    do: DynamicSupervisor.start_child(LearnElixir.QueueSupervisor, {__MODULE__, name})

  @doc "Stops the current queue without asking the supervisor to restart it."
  def stop(name) do
    case whereis(name) do
      nil -> {:error, :not_found}
      pid -> DynamicSupervisor.terminate_child(LearnElixir.QueueSupervisor, pid)
    end
  end

  @doc "Looks up the current PID, or returns `nil` if the name is not registered."
  def whereis(name), do: GenServer.whereis(via(name))

  @doc "Adds a job to the tail and waits for the queue to acknowledge it."
  def push(name, %Job{} = job), do: GenServer.call(via(name), {:push, job})

  @doc "Returns pending jobs in arrival order and empties the queue in the same call."
  def drain(name), do: GenServer.call(via(name), :drain)

  @doc "Deliberately crashes a queue so you can observe a supervisor restart."
  def crash(name), do: GenServer.cast(via(name), :crash)

  @doc """
  Waits up to roughly `timeout` milliseconds for a PID other than the old one.

  Use this from a demo or test: monitor notification, Registry cleanup and
  supervisor restart are separate events, so an immediate lookup can race.
  """
  def await_replacement(name, old_pid, timeout \\ 5_000) do
    find_replacement(name, old_pid, System.monotonic_time(:millisecond) + timeout)
  end

  @doc false
  def start_link(name), do: GenServer.start_link(__MODULE__, :ok, name: via(name))

  @impl true
  def init(:ok), do: {:ok, :queue.new()}

  @impl true
  def handle_call({:push, job}, _from, pending), do: {:reply, :ok, :queue.in(job, pending)}

  def handle_call(:drain, _from, pending), do: {:reply, :queue.to_list(pending), :queue.new()}

  @impl true
  def handle_cast(:crash, _pending), do: exit(:demo_crash)

  defp via(name), do: {:via, Registry, {LearnElixir.QueueRegistry, name}}

  defp find_replacement(name, old_pid, deadline) do
    case whereis(name) do
      pid when is_pid(pid) and pid != old_pid ->
        {:ok, pid}

      _ ->
        if System.monotonic_time(:millisecond) >= deadline do
          {:error, :timeout}
        else
          Process.sleep(10)
          find_replacement(name, old_pid, deadline)
        end
    end
  end
end
