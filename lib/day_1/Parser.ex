defmodule Day1.Parser do
  def parse(file) do
    file
    |> File.read!()
    |> String.split("")
    |> Enum.reject(fn el ->
      case el do
        "(" -> false
        ")" -> false
        _ -> true
      end
    end)
  end
end
