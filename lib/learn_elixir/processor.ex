defmodule LearnElixir.Processor do
  @moduledoc """
  The contract for a module that can process a job.

  A behaviour describes callbacks. Callers choose a module explicitly, unlike
  with a protocol, where Elixir chooses an implementation based on a value's type.
  """

  @callback run(LearnElixir.Job.t()) :: term()
end
