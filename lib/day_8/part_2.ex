defmodule Day8.Part2 do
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
      |> String.split("")
      |> Enum.reject(&(&1 == ""))
      |> Enum.map(fn el ->
        case el do
          "\"" -> 2
          "\\" -> 2
          _ -> 1
        end
      end)
      |> Enum.sum()

    processed_length + 2 - string_length
  end
end
