defmodule ZebbraCredo.MixProject do
  use Mix.Project

  @version "1.2.1"
  @source_url "https://github.com/zebbra/zebbra_credo"

  def project do
    [
      app: :zebbra_credo,
      version: @version,
      elixir: "~> 1.19",
      start_permanent: Mix.env() == :prod,
      deps: deps(),
      aliases: aliases(),
      dialyzer: [
        plt_local_path: "priv/plts",
        plt_core_path: "priv/plts",
        plt_add_apps: [:ex_unit, :mix]
      ],
      description: "zebbra's Credo checks for Elixir apps built on Ash and Phoenix",
      package: package(),
      docs: docs(),
      source_url: @source_url
    ]
  end

  def application do
    [extra_applications: [:logger]]
  end

  defp deps do
    [
      {:credo, "~> 1.7"},
      {:dialyxir, "~> 1.4", only: [:dev, :test], runtime: false},
      {:doctor, "~> 0.23.0", only: [:dev, :test]},
      {:ex_doc, ">= 0.0.0", only: [:dev, :test], runtime: false},
      {:junit_formatter, "~> 3.4", only: :test},
      {:mix_audit, "~> 2.1", only: [:dev, :test], runtime: false}
    ]
  end

  defp aliases do
    [
      lint: [
        "compile --all-warnings --warnings-as-errors",
        "deps.unlock --check-unused",
        "deps.audit",
        "format --check-formatted",
        "credo --strict",
        "doctor",
        # HexDocs publishes these docs, so lint builds them.
        "docs"
        # Too slow for lint and precommit; CI runs dialyzer as a step of its own.
        # "dialyzer"
      ],
      # Tests first: the credo step in lint leaves credo's application started, and the test run needs to start it.
      precommit: [
        "test",
        "lint"
      ]
    ]
  end

  def cli do
    [
      preferred_envs: [
        lint: :test,
        precommit: :test
      ]
    ]
  end

  defp package do
    [
      licenses: ["MIT"],
      links: %{"GitHub" => @source_url},
      files: ~w(lib mix.exs README.md LICENSE CHANGELOG.md)
    ]
  end

  defp docs do
    [
      main: "readme",
      extras: ["README.md"],
      source_ref: "v#{@version}",
      source_url: @source_url
    ]
  end
end
