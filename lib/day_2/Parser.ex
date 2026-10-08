defmodule Day2.Parser do
  def parse(file) do
    file
    |> File.read!()
    |> String.trim()
    |> String.split("\n")
    |> Enum.map(fn el ->
      String.split(el, "x")
      |> Enum.map(&String.to_integer(&1))
    end)
  end
end
