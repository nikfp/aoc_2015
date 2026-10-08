defmodule Day1.Part2 do
  alias Day1.Parser

  def run() do
    Parser.parse("./inputs/day1/run.txt")
    |> Enum.reduce_while({1, 0}, fn el, {counter, floor} ->
      case el do
        "(" -> floor + 1
        ")" -> floor - 1
      end
      |> case do
        floor when floor < 0 -> {:halt, counter}
        floor -> {:cont, {counter + 1, floor}}
      end
    end)
  end
end
