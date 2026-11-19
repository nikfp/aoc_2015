defmodule Day9.Part2 do
  alias Day9.Parser

  def run() do
    "./inputs/day9/test.txt"
    |> Parser.parse()
    |> solve()
  end

  def solve(input_map) do
    input_map
    |> Map.keys()
    |> Enum.map(fn el ->
      get_distance(input_map, el, [], 0)
    end)
    |> dbg()
    |> Enum.max()
  end

  def get_distance(master_locs_map, curr_loc, visited_locs, cur_distance) do
    seen_locs = [curr_loc | visited_locs]

    all_locs = Map.keys(master_locs_map)

    unseen_locs = all_locs -- seen_locs

    case unseen_locs do
      [] ->
        cur_distance

      locations ->
        {next_location, next_distance} =
          Enum.reduce(locations, {curr_loc, 0}, fn el, {loc, max_distance} ->
            cur_loc_data = Map.get(master_locs_map, curr_loc)
            distance_to_next = Map.get(cur_loc_data, el)

            if distance_to_next > max_distance do
              {el, distance_to_next}
            else
              {loc, max_distance}
            end
          end)

        get_distance(
          master_locs_map,
          next_location,
          [curr_loc | visited_locs],
          cur_distance + next_distance
        )
    end
  end
end
