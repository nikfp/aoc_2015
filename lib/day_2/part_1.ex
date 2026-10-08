defmodule Day2.Part1 do
  alias Day2.Parser

  def run() do
    Parser.parse("./inputs/day2/run.txt")
    |> Enum.map(fn [l, w, h] ->
      sides = [
        l * w,
        l * h,
        w * h
      ]

      smallest =
        sides
        |> Enum.min()

      [smallest | Enum.map(sides, &(&1 * 2))]
      |> Enum.sum()
    end)
    |> Enum.sum()
  end
end
