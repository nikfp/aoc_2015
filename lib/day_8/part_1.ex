defmodule Day8.Part1 do
  alias Day8.Parser

  def run() do
    "./inputs/day8/run.txt"
    |> Parser.parse()
    |> Enum.map(&process_string/1)
    |> Enum.sum()
  end

  def process_string(string) do
    string_length = String.length(string)

    processed_length =
      string
      |> String.graphemes()
      |> Enum.take(string_length - 1)
      |> Enum.drop(1)
      |> Enum.join()
      |> String.replace(~r/\\{2}/, "1")
      |> String.replace(~r/\\\"/, "1")
      |> String.replace(~r/\\x[0-9A-Fa-f]{2}/, "1")
      |> String.graphemes()
      |> Enum.count()

    string_length - processed_length
  end
end
