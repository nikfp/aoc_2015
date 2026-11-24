defmodule Day13.Solver do
  def solve(seat_map) do
    [this_seat | rest_seats] = Map.keys(seat_map)

    process_seat(this_seat, rest_seats, seat_map, 0, this_seat)
  end

  # if there are no unvisited seats left, 
  # as shown by an empty list in position 2, 
  # calculate the weight value at the end and return just that
  def process_seat(current_seat, [], seat_weights, total_count, first_seat) do
    current_weight = fetch_weight_values(current_seat, first_seat, seat_weights)

    total_count + current_weight
  end

  def process_seat(current_seat, unvisited_seats, seat_weights, total_count, first_seat) do
    # map over all the unvisited_seats, 
    Enum.map(unvisited_seats, fn el ->
      # get the value of the current seat and the unvisited seat
      value = fetch_weight_values(current_seat, el, seat_weights)
      # add the value to the total count, 
      new_count = value + total_count
      # recurse with unvisited_seats minus the seat being mapped over
      still_unvisited = unvisited_seats -- [el]

      process_seat(el, still_unvisited, seat_weights, new_count, first_seat)
    end)
    # then return the max value in the map
    |> Enum.max()
  end

  def fetch_weight_values(seat_1, seat_2, weights) do
    weight_1 =
      Map.fetch(weights, seat_1)
      |> case do
        {:ok, inner} when is_map(inner) ->
          Map.fetch(inner, seat_2)
          |> case do
            {:ok, value} when is_integer(value) -> value
          end
      end

    weight_2 =
      Map.fetch(weights, seat_2)
      |> case do
        {:ok, inner} when is_map(inner) ->
          Map.fetch(inner, seat_1)
          |> case do
            {:ok, value} when is_integer(value) -> value
          end
      end

    weight_1 + weight_2
  end
end
