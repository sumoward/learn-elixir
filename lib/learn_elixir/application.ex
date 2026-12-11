defmodule LearnElixir.Application do
  @moduledoc """
  Starts the supervision tree. With `:rest_for_one`, if the registry
  goes down, the dynamic supervisor restarts too. A crash in an individual
  queue is handled by the dynamic supervisor instead.
  """

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      {Registry, keys: :unique, name: LearnElixir.QueueRegistry},
      {DynamicSupervisor,
       strategy: :one_for_one, name: LearnElixir.QueueSupervisor, max_restarts: 10, max_seconds: 5}
    ]

    opts = [strategy: :rest_for_one, name: LearnElixir.Supervisor]
    Supervisor.start_link(children, opts)
  end
end
