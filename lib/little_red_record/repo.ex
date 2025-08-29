defmodule LittleRedRecord.Repo do
  use Ecto.Repo,
    otp_app: :little_red_record,
    adapter: Ecto.Adapters.Postgres
end
