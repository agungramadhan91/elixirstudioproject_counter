defmodule LabPhoenixLiveWeb.UserSessionHTML do
  use LabPhoenixLiveWeb, :html

  embed_templates "user_session_html/*"

  defp local_mail_adapter? do
    Application.get_env(:lab_phoenix_live, LabPhoenixLive.Mailer)[:adapter] == Swoosh.Adapters.Local
  end
end
