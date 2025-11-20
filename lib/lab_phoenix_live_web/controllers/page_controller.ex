defmodule LabPhoenixLiveWeb.PageController do
  use LabPhoenixLiveWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
