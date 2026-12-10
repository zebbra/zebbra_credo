Application.put_env(:junit_formatter, :report_dir, Path.expand("reports", __DIR__))
Application.put_env(:junit_formatter, :report_file, "test-junit-report.xml")
Application.put_env(:junit_formatter, :automatic_create_dir?, true)
Application.put_env(:junit_formatter, :include_filename?, true)

ExUnit.start(formatters: [JUnitFormatter, ExUnit.CLIFormatter])
