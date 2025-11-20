defmodule LabPhoenixLiveWeb.CounterLive do
  use LabPhoenixLiveWeb, :live_view

  alias Phoenix.PubSub
  alias LabPhoenixLive.Counter

  @topic "global_counter"

  def mount(_params, _session, socket) do
    PubSub.subscribe(LabPhoenixLive.PubSub, @topic)

    count_state = Counter.get()

    {
      :ok,
      assign(socket, count: count_state)
    }
  end

  def handle_event("inc", _value, socket) do
    Counter.increment()

    {
      :noreply,
      socket
    }
  end

  def handle_info({:counter_updated, new_value}, socket) do

    {
      :noreply, assign(socket, count: new_value)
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
