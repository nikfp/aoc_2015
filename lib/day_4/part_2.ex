defmodule Day4.Part2 do
  @run "yzbqklnj"

  def run() do
    build_hash(@run, 0) |> IO.inspect()
  end

  defp build_hash(starter, number) do
    base = starter <> Integer.to_string(number)

    :crypto.hash(:md5, base)
    |> Base.encode16(case: :lower)
    |> check(starter, number)
  end

  defp check(<<"000000", _rest::binary>>, _input, number) do
    number
  end

  defp check(_, input, number) do
    build_hash(input, number + 1)
  end
end
