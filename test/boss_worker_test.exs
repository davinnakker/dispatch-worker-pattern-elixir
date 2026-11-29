defmodule BossWorkerTest do
  use ExUnit.Case
  doctest BossWorker

  test "greets the world" do
    assert BossWorker.hello() == :world
  end
end
