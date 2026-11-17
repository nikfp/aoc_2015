defmodule Day6.Part2 do
  alias Day6.Parser

  def run() do
    "./inputs/day6/run.txt"
    |> Parser.parse()
    |> Enum.reduce(%{}, fn range, map ->
      handle_range(range, map)
    end)
    |> Map.values()
    |> Enum.sum()
  end

  def handle_range({:on, {[lx, ly], [rx, ry]}}, loc_map) do
    x_axis = order_range(lx, rx)
    y_axis = order_range(ly, ry)

    loop_ranges(x_axis, y_axis, loc_map, fn x, y, map ->
      Map.update(map, {x, y}, 1, fn val -> val + 1 end)
    end)
  end

  def handle_range({:off, {[lx, ly], [rx, ry]}}, loc_map) do
    x_axis = order_range(lx, rx)
    y_axis = order_range(ly, ry)

    loop_ranges(x_axis, y_axis, loc_map, fn x, y, map ->
      case Map.get(map, {x, y}, nil) do
        val when is_integer(val) and val > 1 ->
          Map.update!(map, {x, y}, fn count -> count - 1 end)

        nil ->
          map

        _val ->
          Map.delete(map, {x, y})
      end
    end)
  end

  def handle_range({:toggle, {[lx, ly], [rx, ry]}}, loc_map) do
    x_axis = order_range(lx, rx)
    y_axis = order_range(ly, ry)

    loop_ranges(x_axis, y_axis, loc_map, fn x, y, map ->
      Map.update(map, {x, y}, 2, fn val -> val + 2 end)
    end)
  end

  def loop_ranges([lower_x, upper_x], [lower_y, upper_y], loc_map, ops_function) do
    lower_x..upper_x
    |> Enum.reduce(loc_map, fn x, map ->
      lower_y..upper_y
      |> Enum.reduce(map, fn y, inner_map ->
        ops_function.(x, y, inner_map)
      end)
    end)
  end

  def order_range(a, b) do
    [a, b]
    |> Enum.sort(:asc)
  end
end
