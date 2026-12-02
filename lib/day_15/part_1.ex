defmodule Day15.Part1 do
  alias Day15.Parser

  def run() do
    "./inputs/day15/test.txt"
    |> Parser.parse(["calories"])
    |> solve()
  end

  def solve({ingredients_list, properties_map}) do
    properties_list = Map.keys(properties_map)

    check_properties(ingredients_list, properties_list, properties_map, %{}, 0, 3)
  end

  def check_properties(
        [last_ingredient],
        props_list,
        props_map,
        result_map,
        starting_count,
        limit
      ) do
    count_value = (limit - starting_count) |> dbg() 

    props_list
    |> Enum.reduce(result_map, fn el, map ->
      multiplier = Map.get(props_map, el) |> Map.get(last_ingredient)

      value =
        max(multiplier, 0)
        |> Kernel.*(count_value)

      Map.update(map, el, [value], fn list -> [value | list] end)
    end)
    |> Map.values()
    |> dbg()
    |> Enum.map(fn list ->
      Enum.filter(list, &(&1 > 0))
      |> Enum.sum()
    end)
    |> Enum.product()
  end

  def check_properties(
        [next_ingredient | rest_ingredients],
        props_list,
        props_map,
        result_map,
        starting_count,
        limit
      ) do
    starting_count..limit
    |> Enum.reduce(0, fn count, total ->
      updated_results =
        props_list
        |> Enum.reduce(result_map, fn el, map ->
          multiplier = Map.get(props_map, el) |> Map.get(next_ingredient)

          value =
            max(multiplier, 0)
            |> Kernel.*(count)

          Map.update(map, el, [value], fn list -> [value | list] end)
        end)

      check_properties(rest_ingredients, props_list, props_map, updated_results, count, limit)
      |> dbg()
      |> max(total)
    end)
  end
end
