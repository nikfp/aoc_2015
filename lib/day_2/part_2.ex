defmodule Day2.Part2 do
  alias Day2.Parser

  def run() do
    Parser.parse("./inputs/day2/run.txt")
    |> Enum.map(fn [l, w, h] ->
      perimiters = [
        (l + w) * 2,
        (l + h) * 2,
        (w + h) * 2
      ]

      smallest_p =
        perimiters
        |> Enum.min()

      l * w * h + smallest_p
    end)
    |> Enum.sum()
  end
end
