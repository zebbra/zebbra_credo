# The config-error tests wait on a crashing Credo task, which outlasts the 100 ms default under load.
ExUnit.configure(formatters: [JUnitFormatter, ExUnit.CLIFormatter], assert_receive_timeout: 1_000)
ExUnit.start()
