defmodule Day1.Part1 do
  alias Day1.Parser

  def run() do
    Parser.parse("./inputs/day1/run.txt")
    |> Enum.reduce(0, fn
      "(", acc ->
        acc + 1

      ")", acc ->
        acc - 1
    end)
  end
end
