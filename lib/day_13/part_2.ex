defmodule Day13.Part2 do
  alias Day13.Parser
  alias Day13.Solver

  @you "You"

  def run_test() do
    "./inputs/day13/test.txt"
    |> Parser.parse()
    |> add_you_too()
    |> Solver.solve()
  end

  def run_prod() do
    "./inputs/day13/run.txt"
    |> Parser.parse()
    |> add_you_too()
    |> Solver.solve()
  end

  def add_you_too(input_map) do
    keys = Map.keys(input_map)

    you_map =
      Enum.reduce(keys, %{}, fn el, acc ->
        Map.put(acc, el, 0)
      end)

    add_you_to_input =
      Enum.reduce(keys, input_map, fn el, acc ->
        Map.update(acc, el, %{}, fn sub_map ->
          Map.put(sub_map, @you, 0)
        end)
      end)

    Map.put(add_you_to_input, @you, you_map)
  end
end
