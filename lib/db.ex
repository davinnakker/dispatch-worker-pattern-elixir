defmodule App.Database do
  use GenServer

  # api
  def start_db() do
    GenServer.start_link(__MODULE__, %{})
  end

  def put(pid, request) do
    GenServer.call(pid, request)
  end

  def get(pid, request) do
    GenServer.call(pid, request)
  end

  # callbacks
  @impl true
  def init(init_arg) do
    {:ok, init_arg}
  end

  @impl true
  def handle_call({:put, key, value}, _from, state) do
    new_state = Map.put(state, key, value)
    {:reply, "Value: #{key} at Key: #{key}", new_state}
  end

  @impl true
  def handle_call({:get, key}, _from, state) do
    {:reply, Map.get(state, key), state}
  end
end
