defmodule Day3.Parser do
  def parse(file) do
    file
    |> File.read!()
    |> String.trim()
    |> String.split("")
    |> Enum.reject(&(&1 == ""))
  end
end
