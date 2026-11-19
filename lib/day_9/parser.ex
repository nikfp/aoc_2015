defmodule Day9.Parser do
  def parse(file) do
    file
    |> File.read!()
    |> String.split("\n")
    |> Enum.reject(&(&1 == ""))
    |> Enum.map(fn line ->
      [from, _, to, _, distance_string] =
        line
        |> String.split(" ")

      {from, to, distance_string |> String.to_integer()}
    end)
    |> Enum.reduce(%{}, fn line, acc ->
      {from, to, distance} = line

      Map.update(acc, from, %{to => distance}, fn map ->
        Map.put(map, to, distance)
      end)
      |> Map.update(to, %{from => distance}, fn map ->
        Map.put(map, from, distance)
      end)
    end)
  end
end
