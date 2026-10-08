defmodule Day3.Part1 do
  alias Day3.Parser

  def run() do
    {locations_map, _} =
      "./inputs/day3/run.txt"
      |> Parser.parse()
      |> Enum.reduce({%{{0, 0} => :ok}, {0, 0}}, fn dir, {locations, {cur_x, cur_y}} ->
        new_loc =
          case dir do
            ">" -> {cur_x + 1, cur_y}
            "<" -> {cur_x - 1, cur_y}
            "^" -> {cur_x, cur_y + 1}
            "v" -> {cur_x, cur_y - 1}
          end

        {Map.put_new(locations, new_loc, :ok), new_loc}
      end)

    Enum.count(locations_map)
  end
end
