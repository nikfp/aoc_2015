defmodule Day3.Part2 do
  alias Day3.Parser

  def run() do
    {locations_map, _, _} =
      "./inputs/day3/run.txt"
      |> Parser.parse()
      |> Enum.chunk_every(2)
      |> Enum.reduce({%{{0, 0} => :ok}, {0, 0}, {0, 0}}, fn [santa_dir, robot_dir],
                                                            {locations, santa_loc, robot_loc} ->
        new_santa = new_loc(santa_loc, santa_dir)

        new_robot = new_loc(robot_loc, robot_dir)

        new_map =
          locations
          |> Map.put(new_santa, :ok)
          |> Map.put(new_robot, :ok)

        {new_map, new_santa, new_robot}
      end)

    Enum.count(locations_map)
  end

  defp new_loc({cur_x, cur_y}, char) do
    case char do
      ">" -> {cur_x + 1, cur_y}
      "<" -> {cur_x - 1, cur_y}
      "^" -> {cur_x, cur_y + 1}
      "v" -> {cur_x, cur_y - 1}
    end
  end
end
