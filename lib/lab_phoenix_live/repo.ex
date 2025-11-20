defmodule LabPhoenixLive.Repo do
  use Ecto.Repo,
    otp_app: :lab_phoenix_live,
    adapter: Ecto.Adapters.Postgres
end
