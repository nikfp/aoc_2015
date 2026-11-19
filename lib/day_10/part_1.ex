defmodule Day10.Part1 do
  def run() do
    # "1"
    "1113122113"
    |> process(50)
    |> String.length()
  end

  def process(string, 0) do
    string
  end

  def process(string, iterations) do
    string
    |> String.split("")
    |> Enum.reject(&(&1 == ""))
    |> Enum.chunk_by(& &1)
    |> Enum.flat_map(fn chunk ->
      [length(chunk) |> Integer.to_string(), hd(chunk)]
    end)
    |> Enum.join()
    |> process(iterations - 1)
  end
end
