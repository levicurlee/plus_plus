defmodule PlusPlus.Server do
  use GenServer
  alias PlusPlus.Counter

  # Client API

  def start_link(init_value) do
    GenServer.start_link(__MODULE__, init_value, name: __MODULE__)
  end

  def increment do
    GenServer.cast(__MODULE__, :increment)
  end

  def decrement do
    GenServer.cast(__MODULE__, :decrement)
  end

  def add(val) do
    GenServer.cast(__MODULE__, {:add, val})
  end

  def show do
    GenServer.call(__MODULE__, :show)
  end

  # Server Callbacks

  @impl GenServer
  def init(init_value) do
    {:ok, Counter.new(init_value)}
  end

  @impl GenServer
  def handle_cast(:increment, state) do
    {:noreply, Counter.increment(state)}
  end

  @impl GenServer
  def handle_cast(:decrement, state) do
    {:noreply, Counter.decrement(state)}
  end

  @impl GenServer
  def handle_cast({:add, val}, state) do
    {:noreply, Counter.add(state, val)}
  end

  @impl GenServer
  def handle_call(:show, _from, state) do
    {:reply, Counter.show(state), state}
  end

  @impl GenServer
  def handle_call(:clear, _from, _state) do
    counter = Counter.new("0")
    {:reply, Counter.show(counter), counter}
  end
end
