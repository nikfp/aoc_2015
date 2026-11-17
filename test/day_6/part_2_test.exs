defmodule Day6.Part2Test do
  use ExUnit.Case

  alias Day6.Part2

  describe "Day 6 Part 2" do
    test "order_range/2 returns entries in correct order" do
      assert Part2.order_range(1, 2) == [1, 2]
      assert Part2.order_range(3, 2) == [2, 3]
    end

    test "handle_range/2 for :on adds entry if none exists" do
      left = [0, 0]
      right = [3, 3]
      map = %{}

      assert Map.keys(map) |> Enum.count() == 0

      map = Part2.handle_range({:on, {left, right}}, map)

      assert Map.keys(map) |> Enum.count() == 16
      assert Map.values(map) |> Enum.uniq() == [1]
    end

    test "handle_range/2 for :on increments if entry exists" do
      left = [1, 1]
      right = [1, 1]

      map = %{
        {1, 1} => 1
      }

      assert Map.keys(map) |> Enum.count() == 1
      assert Map.values(map) |> Enum.sum() == 1

      map = Part2.handle_range({:on, {left, right}}, map)

      assert Map.keys(map) |> Enum.count() == 1
      assert Map.values(map) |> Enum.sum() == 2
    end

    test "handle_range/2 for :off decrements count if count > 1" do
      left = [1, 1]
      right = [1, 1]

      map = %{
        {1, 1} => 2
      }

      assert Map.keys(map) |> Enum.count() == 1
      assert Map.values(map) |> Enum.sum() == 2

      map = Part2.handle_range({:off, {left, right}}, map)

      assert Map.keys(map) |> Enum.count() == 1
      assert Map.values(map) |> Enum.sum() == 1
    end

    test "handle_range/2 for :off deletes entry if count is 1" do
      left = [1, 1]
      right = [1, 1]

      map = %{
        {1, 1} => 1
      }

      assert Map.keys(map) |> Enum.count() == 1
      assert Map.values(map) |> Enum.sum() == 1

      map = Part2.handle_range({:off, {left, right}}, map)

      assert Map.keys(map) |> Enum.count() == 0
      assert Map.values(map) |> Enum.sum() == 0
    end

    test "handle_range/2 for :off passes map through unchanged if delete targets non-entry" do
      left = [1, 1]
      right = [1, 1]

      map = %{
        {0, 0} => 1
      }

      assert Map.keys(map) |> Enum.count() == 1
      assert Map.values(map) |> Enum.sum() == 1

      map = Part2.handle_range({:off, {left, right}}, map)

      assert Map.keys(map) |> Enum.count() == 1
      assert Map.values(map) |> Enum.sum() == 1
    end

    test "handle_range/2 for :toggle adds entry with count of 2 if no entry" do
      
      left = [1, 1]
      right = [1, 1]
      map = %{}

      assert Map.keys(map) |> Enum.count() == 0

      map = Part2.handle_range({:toggle, {left, right}}, map)

      assert Map.keys(map) |> Enum.count() == 1
      assert Map.values(map) |> Enum.sum() == 2
    end

    test "handle_range/2 for :toggle increments by 2 if entry exists" do
      
      left = [1, 1]
      right = [1, 1]

      map = %{
        {1, 1} => 1
      }

      assert Map.keys(map) |> Enum.count() == 1
      assert Map.values(map) |> Enum.sum() == 1

      map = Part2.handle_range({:toggle, {left, right}}, map)

      assert Map.keys(map) |> Enum.count() == 1
      assert Map.values(map) |> Enum.sum() == 3
    end
  end
end
