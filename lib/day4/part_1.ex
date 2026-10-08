defmodule Day4.Part1 do
  # @test_1 "abcdef"
  # @test_2 "pqrstuv"

  @run "yzbqklnj"

  def run() do
    # build_hash(@test_1, 0) |> IO.inspect()
    # build_hash(@test_2, 0) |> IO.inspect()
    build_hash(@run, 0) |> IO.inspect()
  end

  defp build_hash(starter, number) do
    base = starter <> Integer.to_string(number)

    :crypto.hash(:md5, base)
    |> Base.encode16(case: :lower)
    |> check(starter, number)
  end

  defp check(<<"00000", _rest::binary>>, _input, number) do
    number
  end

  defp check(_, input, number) do
    build_hash(input, number + 1)
  end
end
