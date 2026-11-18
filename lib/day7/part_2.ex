defmodule Day7.Part2 do
  alias Day7.Parser
  alias Day7.Part1

  def run() do
    new_b_value = Part1.run()

    "./inputs/day7/run.txt"
    |> Parser.parse()
    |> Map.update("b", new_b_value, fn entry ->
      Map.update(entry, :value, new_b_value, fn _ -> new_b_value end)
    end)
    |> Part1.solve("a")
  end
end
