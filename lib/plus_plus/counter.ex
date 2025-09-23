defmodule PlusPlus.Counter do
  @moduledoc """
  construct a counter from a string
  """
  def new(string) do
    String.to_integer(string)
  end

  def add(acc, val) do
    acc + val
  end

  def increment(acc) do
    acc + 1
  end

  def decrement(acc) do
    acc - 1
  end

  def show(1) do
    "There be 1 item"
  end

  def show(acc) do
    "There arrrr #{acc} items"
  end
end
