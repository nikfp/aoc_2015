defmodule Day13.Parser do
  def parse(file) do
    file
    |> File.read!()
    |> String.split("\n")
    |> Enum.reject(&(&1 == ""))
    |> Enum.map(&splitter/1)
    |> Enum.reduce(%{}, fn el, acc ->
      {from, count, to} = el

      Map.update(acc, from, %{to => count}, fn map ->
        Map.put(map, to, count)
      end)
    end)
  end

  def splitter(line) do
    [name_1, _, direction, count, _, _, _, _, _, _, name_2] =
      line
      |> String.replace(".", "")
      |> String.split(" ")

    signed_count =
      case direction do
        "gain" -> String.to_integer(count)
        "lose" -> 0 - String.to_integer(count)
      end

    {name_1, signed_count, name_2}
  end
end
