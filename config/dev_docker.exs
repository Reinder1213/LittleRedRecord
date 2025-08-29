import Config

# Configure your database for Docker development
config :little_red_record, LittleRedRecord.Repo,
  username: "postgres",
  password: "postgres",
  hostname: "db",
  database: "little_red_record_db",
  port: "5432",
  stacktrace: true,
  show_sensitive_data_on_connection_error: true,
  pool_size: 10

# For development, we disable any cache and enable
# debugging and code reloading.
config :little_red_record, LittleRedRecordWeb.Endpoint,
  # Binding to all interfaces for Docker
  http: [ip: {0, 0, 0, 0}, port: 4000],
  check_origin: false,
  code_reloader: true,
  debug_errors: true,
  secret_key_base: "lXmZ/Lo0YmpgRHgyKttq1cDICGAykQoDV4+fKcpLAG6pPXj+LvC+snxSrK1LIaRT",
  watchers: []

# Enable dev routes for dashboard and mailbox
config :little_red_record, dev_routes: true

# Do not include metadata nor timestamps in development logs
config :logger, :console, format: "[$level] $message\n"

# Set a higher stacktrace during development
config :phoenix, :stacktrace_depth, 20

# Initialize plugs at runtime for faster development compilation
config :phoenix, :plug_init_mode, :runtime

# Disable swoosh api client as it is only required for production adapters.
config :swoosh, :api_client, false
