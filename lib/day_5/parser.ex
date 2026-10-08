defmodule Day5.Parser do
  def parse(file) do
    file
    |> File.read!()
    |> String.split("\n")
    |> Enum.reject(&(&1 == ""))
  end
end
