defmodule LabPhoenixLive.Counter do
  use GenServer
  alias Phoenix.PubSub

   @topic "global_counter"


  # ========== API FUNCTION ==========
  def start_link(_args) do
    # you may want to register your server with `name: __MODULE__`
    # as a third argument to `start_link`
    GenServer.start_link(__MODULE__, 0, name: __MODULE__)
  end

  def get() do
    GenServer.call(__MODULE__, :get)
  end

  def increment() do
    GenServer.cast(__MODULE__, :increment)
  end

  def reset() do
    GenServer.cast(__MODULE__, :reset)
  end



  # ========== GEN SERVER CALLBACK ==========
  def init(initial_value) do
    {:ok, initial_value}
  end

  def handle_call(:get, _from, count) do
    {:reply, count, count}
  end

  def handle_cast(:increment, count) do
    new_count = count + 1

    PubSub.broadcast(LabPhoenixLive.PubSub, @topic, {:counter_updated, new_count})

    {:noreply, new_count}
  end

  def handle_cast(:reset, _count) do
    PubSub.broadcast(RealtimeDemo.PubSub, @topic, {:counter_updated, 0})
    {:noreply, 0}
  end

end
