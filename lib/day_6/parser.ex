defmodule Day6.Parser do
  def parse(file) do
    file
    |> File.read!()
    |> String.split("\n")
    |> Enum.reject(&(&1 == ""))
    |> Enum.map(&parse_line/1)
  end

  defp parse_line("turn on " <> data) do
    data = parse_ranges(data)
    {:on, data}
  end

  defp parse_line("turn off " <> data) do
    data = parse_ranges(data)
    {:off, data}
  end

  defp parse_line("toggle " <> data) do
    data = parse_ranges(data)
    {:toggle, data}
  end

  defp parse_ranges(range_string) do
    [left, _, right] =
      range_string
      |> String.split(" ")
      |> Enum.reject(&(&1 == ""))

    {parse_range(left), parse_range(right)}
  end

  defp parse_range(input) do
    input
    |> String.split(",")
    |> Enum.reject(&(&1 == "" || &1 == ","))
    |> Enum.map(&String.to_integer/1)
  end
end
