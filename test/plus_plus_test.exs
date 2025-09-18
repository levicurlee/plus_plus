defmodule PlusPlusTest do
  use ExUnit.Case
  doctest PlusPlus

  test "greets the world" do
    assert PlusPlus.hello() == :world
  end
end
