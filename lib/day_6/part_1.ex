defmodule Day6.Part1 do
  alias Day6.Parser
  import Bitwise

  def run() do
    "./inputs/day6/run.txt"
    |> Parser.parse()
    |> solve()
  end

  def solve(instructions) do
    instructions = Enum.map(instructions, &prepare/1)

    Enum.reduce(0..999, 0, fn y, total ->
      row =
        Enum.reduce(instructions, 0, fn
          {action, mask, lower_y, upper_y}, row
          when y >= lower_y and y <= upper_y ->
            update_row(action, row, mask)

          _, row ->
            row
        end)

      total + popcount(row, 0)
    end)
  end

  def prepare({action, {[lx, ly], [rx, ry]}}) do
    lower_x = min(lx, rx)
    lower_y = min(ly, ry)
    upper_x = max(lx, rx)
    upper_y = max(ly, ry)

    width = upper_x - lower_x + 1

    mask = ((1 <<< width) - 1) <<< lower_x

    {action, mask, lower_y, upper_y}
  end

  defp update_row(:on, row, mask), do: bor(row, mask)
  defp update_row(:off, row, mask), do: band(row, bnot(mask))
  defp update_row(:toggle, row, mask), do: bxor(row, mask)

  defp popcount(0, count), do: count

  defp popcount(bits, count) do
    popcount(band(bits, bits - 1), count + 1)
  end
end
