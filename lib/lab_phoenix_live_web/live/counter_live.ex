defmodule LabPhoenixLiveWeb.CounterLive do
  use LabPhoenixLiveWeb, :live_view

  alias Phoenix.PubSub

  @topic "global_counter"

  def mount(_params, _session, socket) do
    PubSub.subscribe(LabPhoenixLive.PubSub, @topic)

    {
      :ok,
      assign(socket, count: 0)
    }
  end

  def handle_event("inc", _value, socket) do
    PubSub.broadcast(LabPhoenixLive.PubSub, @topic, :increase)
    {
      :noreply,
      socket
    }
  end

  def handle_info(:increase, socket) do
    {
      :noreply, update(socket, :count, &(&1 + 1))
    }
  end

  def render(assigns) do
    ~H"""
    <div class="p-10 text-center">
      <h1 class="text-4xl font-bold">Counter: <%= @count %></h1>

      <button
        phx-click="inc"
        class="mt-4 px-4 py-2 bg-blue-600 text-white rounded"
      >
        + Tambah
      </button>
    </div>
    """
  end
end
