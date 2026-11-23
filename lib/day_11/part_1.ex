defmodule Day11.Part1 do
  def run() do
    "hxbxwxba"
    |> next_password()
  end

  def next_password(password) do
    unless Regex.match?(~r/\A[a-z]{8}\z/, password) do
      raise ArgumentError, "expected exactly eight lowercase ASCII letters"
    end

    password
    |> String.to_charlist()
    |> Stream.iterate(&increment/1)
    |> Stream.drop(1)
    |> Enum.find(&valid?/1)
    |> List.to_string()
  end

  defp valid?(chars) do
    Enum.all?(chars, &(&1 not in [?i, ?o, ?l])) and
      straight?(chars) and
      two_pairs?(chars)
  end

  # Increment rightmost first, propagating any carry.
  defp increment(chars) do
    chars
    |> Enum.reverse()
    |> carry()
    |> Enum.reverse()
  end

  defp carry([?z | rest]), do: [?a | carry(rest)]
  defp carry([char | rest]), do: [char + 1 | rest]

  defp carry([]) do
    raise ArgumentError, "password space exhausted"
  end

  # Slide forward one character at a time.
  defp straight?([a, b, c | _rest])
       when b == a + 1 and c == b + 1,
       do: true

  defp straight?([_ | rest]), do: straight?(rest)
  defp straight?([]), do: false

  defp two_pairs?(chars) do
    chars
    |> collect_pairs(MapSet.new())
    |> MapSet.size()
    |> Kernel.>=(2)
  end

  # Consume both characters so pairs cannot overlap.
  defp collect_pairs([a, a | rest], pairs) do
    collect_pairs(rest, MapSet.put(pairs, a))
  end

  defp collect_pairs([_ | rest], pairs) do
    collect_pairs(rest, pairs)
  end

  defp collect_pairs([], pairs), do: pairs
end
