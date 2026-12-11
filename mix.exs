defmodule LearnElixir.MixProject do
  use Mix.Project

  def project do
    [
      app: :learn_elixir,
      version: "0.1.0",
      elixir: "~> 1.20.0",
      start_permanent: Mix.env() == :prod,
      deps: []
    ]
  end

  def application do
    [
      extra_applications: [:logger],
      mod: {LearnElixir.Application, []}
    ]
  end
end
