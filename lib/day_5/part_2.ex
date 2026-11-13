defmodule Day5.Part2 do
  alias Day5.Parser

  def run() do
    "./inputs/day5/run.txt"
    |> Parser.parse()
    |> Enum.map(fn line ->
      line
      |> String.split("")
      |> Enum.reject(&(&1 == ""))
    end)
    |> filter_for_appears_twice()
    |> filter_for_repeat_around()
    |> Enum.count()
  end

  defp filter_for_appears_twice(input) do
    input
    |> Enum.filter(&has_pairs_appears_twice?/1)
  end

  defp has_pairs_appears_twice?(line) do
    line
    |> Stream.with_index()
    |> Enum.chunk_every(2, 1, :discard)
    |> Enum.reduce(%{}, fn [{left_letter, left_number}, {right_letter, right_number}], acc ->
      Map.update(acc, {left_letter, right_letter}, [left_number, right_number], fn list ->
        list ++ [left_number, right_number]
      end)
    end)
    |> Map.values()
    |> Enum.any?(fn list ->
      list
      |> Enum.uniq()
      |> Enum.count()
      |> case do
        val when val > 3 -> true
        _ -> false
      end
    end)
  end

  defp filter_for_repeat_around(input) do
    input
    |> Enum.filter(&has_repeat_around?/1)
  end

  defp has_repeat_around?(line) do
    line
    |> Stream.chunk_every(3, 1, :discard)
    |> Enum.map(& &1)
    |> Enum.reduce_while(false, fn el, acc ->
      case el do
        [a, _, a] -> {:halt, true}
        _ -> {:cont, acc}
      end
    end)
  end
end
