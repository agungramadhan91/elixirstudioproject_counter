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
    <div class="p-10 text-center flex flex-col justify-center items-center h-full">
      <div class="mx-0 py-3">
        <h1 class="text-4xl font-bold text-cyan-800">Counter: <%= @count %></h1>
      </div>

      <div>
        <button
          phx-click="inc"
          class="btn btn-neutral"
        >
          + Tambah
        </button>
      </div>
    </div>
    """
  end
end
