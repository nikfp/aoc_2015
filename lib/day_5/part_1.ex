defmodule Day5.Part1 do
  alias Day5.Parser

  def run() do
    "./inputs/day5/run.txt"
    |> Parser.parse()
    |> filter_for_three_vowels()
    |> filter_for_double_letter()
    |> filter_out_bad_strings()
    |> Enum.count()
  end

  defp filter_out_bad_strings(list) do
    list
    |> Enum.reject(&has_bad_strings?/1)
  end

  defp filter_for_double_letter(list) do
    list
    |> Enum.filter(&has_double_letters?/1)
  end

  defp filter_for_three_vowels(list) do
    list
    |> Enum.filter(&has_3_vowels?/1)
  end

  def has_3_vowels?(input) do
    input
    |> String.split("")
    |> Enum.filter(fn el ->
      String.match?(el, ~r/a|e|i|o|u/)
    end)
    |> Enum.count()
    |> case do
      val when val >= 3 -> true
      _ -> false
    end
  end

  def has_double_letters?(input) do
    input
    |> String.split("")
    |> Enum.chunk_every(2, 1, :discard)
    |> Enum.any?(fn [l, r] -> l == r end)
  end

  def has_bad_strings?(input) do
    input
    |> String.match?(~r/ab|cd|pq|xy/)
  end
end
