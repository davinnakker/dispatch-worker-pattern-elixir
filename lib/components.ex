defmodule App.Components.Interface do
  @callback start() :: {:ok, pid()}
end

defmodule App.Components.Servo do
  @behaviour App.Components.Interface

  @impl true
  @spec start() :: {:ok, pid()}
  def start() do
    Task.start(fn -> servo() end)
  end

  @spec servo() :: no_return()
  def servo() do
    receive do
      {:move, instruction} -> IO.puts("SERVO MOVING: #{inspect(instruction)}")
      command -> IO.puts("SERVO - UNKNOWN COMMAND: #{inspect(command)}")
    end
    servo()
  end
end

defmodule App.Components.Motor do
  @behaviour App.Components.Interface

  @impl true
  @spec start() :: {:ok, pid()}
  def start() do
    Task.start(fn -> motor() end)
  end

  @spec motor() :: no_return()
  def motor() do
    receive do
      {:move, instruction} -> IO.puts("MOTOR MOVING: #{inspect(instruction)}")
      {:stop} -> IO.puts("MOTOR: stopped")
      command -> IO.puts("MOTOR - UNKNOWN COMMAND: #{inspect(command)}")
    end
    motor()
  end
end

defmodule App.Components.Camera do
  @behaviour App.Components.Interface

  @impl true
  @spec start() :: {:ok, pid()}
  def start() do
    Task.start(fn -> camera() end)
  end

  @spec camera() :: no_return()
  def camera() do
    receive do
      {:record} -> IO.puts("CAMERA STATE: recording")
      {:stop} -> IO.puts("CAMERA STATE: stopped")
      command -> IO.puts("CAMERA - UNKNOWN COMMAND: #{inspect(command)}")
    end
    camera()
  end
end

defmodule App.Components.Sensor do
  @behaviour App.Components.Interface

  @impl true
  @spec start() :: {:ok, pid()}
  def start() do
    Task.start(fn -> sensor() end)
  end

  @spec sensor() :: no_return()
  def sensor() do
    receive do
      {:start} -> IO.puts("SENSOR STATE: started")
      {:read} -> IO.puts("SENSOR STATE: reading")
      {:stop} -> IO.puts("SENSOR STATE: stopped")
      command -> IO.puts("SENSOR - UNKNOWN COMMAND: #{inspect(command)}")
    end
    sensor()
  end
end
