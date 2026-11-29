defmodule App.Dispatch do

  def start(components) do
    Task.start(fn -> receive_commands(components) end)
  end

  def receive_commands(components) do
    receive do
      {:command, component, command} -> send(Map.get(components, component), command)
    end
    receive_commands(components)
  end
end
