defmodule PlusPlusTest do
  use ExUnit.Case

  test "greets the world" do
    assert PlusPlus.hello() == :world
  end

  test "add/1 adds two numbers" do
    assert PlusPlus.Counter.add(1, 2) == 3
  end

  test "increment/1 increments a number" do
    assert PlusPlus.Counter.increment(1) == 2
  end

  test "decrement/1 decrements a number" do
    assert PlusPlus.Counter.decrement(1) == 0
  end

  test "show/1 returns the correct string for 1" do
    assert PlusPlus.Counter.show(1) == "There be 1 item"
  end

  test "show/1 returns the correct string for multiple items" do
    assert PlusPlus.Counter.show(2) == "There arrrr 2 items"
  end
end
