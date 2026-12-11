defmodule LearnElixir.QueueTest do
  use ExUnit.Case, async: true

  alias LearnElixir.{Job, Queue}

  setup do
    name = make_ref()
    {:ok, pid} = Queue.start(name)
    on_exit(fn -> Queue.stop(name) end)
    %{name: name, pid: pid}
  end

  test "resolves the name, rejects duplicates, and drains in FIFO order", %{name: name, pid: pid} do
    assert Queue.whereis(name) == pid
    assert Queue.start(name) == {:error, {:already_started, pid}}

    first = Job.new(1, "first")
    second = Job.new(2, "second")
    assert :ok = Queue.push(name, first)
    assert :ok = Queue.push(name, second)
    assert Queue.drain(name) == [first, second]
    assert Queue.drain(name) == []
  end

  @tag capture_log: true
  test "a crash replaces only the failed queue and resets its state", %{name: name, pid: pid} do
    sibling = make_ref()
    {:ok, sibling_pid} = Queue.start(sibling)
    on_exit(fn -> Queue.stop(sibling) end)
    job = Job.new(1, "pending")

    assert :ok = Queue.push(name, job)
    assert :ok = Queue.push(sibling, job)
    monitor = Process.monitor(pid)
    assert :ok = Queue.crash(name)
    assert_receive {:DOWN, ^monitor, :process, ^pid, :demo_crash}, 5_000

    assert {:ok, replacement} = Queue.await_replacement(name, pid)
    refute replacement == pid
    assert Queue.drain(name) == []
    assert Queue.whereis(sibling) == sibling_pid
    assert Queue.drain(sibling) == [job]
    assert :ok = Queue.push(name, job)
    assert Queue.drain(name) == [job]
  end

  @tag capture_log: true
  test "four consecutive crashes preserve a sibling queue", %{name: name, pid: pid} do
    sibling = make_ref()
    {:ok, sibling_pid} = Queue.start(sibling)
    on_exit(fn -> Queue.stop(sibling) end)
    job = Job.new(1, "pending")
    assert :ok = Queue.push(sibling, job)

    Enum.reduce(1..4, pid, fn _, current_pid ->
      monitor = Process.monitor(current_pid)
      assert :ok = Queue.crash(name)
      assert_receive {:DOWN, ^monitor, :process, ^current_pid, :demo_crash}, 5_000
      assert {:ok, replacement} = Queue.await_replacement(name, current_pid)
      assert Queue.whereis(sibling) == sibling_pid
      replacement
    end)

    assert Queue.drain(sibling) == [job]
  end
end
