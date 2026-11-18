defmodule Day7.Part1 do
  alias Day7.Parser

  def run() do
    "./inputs/day7/run.txt"
    |> Parser.parse()
    |> solve("a")
  end

  def solve(lines, _target) do
    %{value: value} =
      lines
      |> split_sets()
      |> process_sets()
      |> Map.get("a", :value_not_present)

    value
  end

  def split_sets(lines) do
    lines
    |> Enum.reduce({%{}, %{}}, fn {key, %{value: value} = el}, {has_value, missing_value} ->
      case value do
        nil -> {has_value, Map.put(missing_value, key, el)}
        _ -> {Map.put(has_value, key, el), missing_value}
      end
    end)
  end

  def process_sets({has_value, missing_value}) when map_size(missing_value) == 0 do
    has_value
  end

  def process_sets({has_value, missing_value}) do
    # get pairs for missing_value map and iterate them

    missing_value
    |> Enum.reduce({has_value, missing_value}, fn data, {hv_list, mv_list} ->
      {loc, %{operation: operation, required_entries: req_entries}} = data

      all_req_entries_present =
        Enum.all?(req_entries, fn entry -> Map.has_key?(has_value, entry) end)

      case all_req_entries_present do
        true ->
          case operation do
            {:operator, left, :and, right, _} when is_integer(left) ->
              %{value: value} = Map.get(hv_list, right)

              result = UInt16.bit_and(left, value)

              {location_data, updated_mv_list} = Map.pop(mv_list, loc)

              new_loc_data = Map.update!(location_data, :value, fn _ -> result end)

              {Map.put(hv_list, loc, new_loc_data), updated_mv_list}

            {:operator, left, :and, right, _} ->
              %{value: left_value} = Map.get(hv_list, left)
              %{value: right_value} = Map.get(hv_list, right)

              result = UInt16.bit_and(left_value, right_value)

              {location_data, updated_mv_list} = Map.pop(mv_list, loc)

              new_loc_data = Map.update!(location_data, :value, fn _ -> result end)

              {Map.put(hv_list, loc, new_loc_data), updated_mv_list}

            {:operator, left, :or, right, _} ->
              %{value: left_value} = Map.get(hv_list, left)
              %{value: right_value} = Map.get(hv_list, right)

              result = UInt16.bit_or(left_value, right_value)

              {location_data, updated_mv_list} = Map.pop(mv_list, loc)

              new_loc_data = Map.update!(location_data, :value, fn _ -> result end)

              {Map.put(hv_list, loc, new_loc_data), updated_mv_list}

            {:operator, from, :lshift, count, _} ->
              %{value: value} = Map.get(hv_list, from)

              result = UInt16.shl(value, count)

              {location_data, updated_mv_list} = Map.pop(mv_list, loc)

              new_loc_data = Map.update!(location_data, :value, fn _ -> result end)

              {Map.put(hv_list, loc, new_loc_data), updated_mv_list}

            {:operator, from, :rshift, count, _} ->
              %{value: value} = Map.get(hv_list, from)

              result = UInt16.shr(value, count)

              {location_data, updated_mv_list} = Map.pop(mv_list, loc)

              new_loc_data = Map.update!(location_data, :value, fn _ -> result end)

              {Map.put(hv_list, loc, new_loc_data), updated_mv_list}

            {:not, from, _} ->
              %{value: value} = Map.get(hv_list, from)

              result = UInt16.bit_not(value)

              {location_data, updated_mv_list} = Map.pop(mv_list, loc)

              new_loc_data = Map.update!(location_data, :value, fn _ -> result end)

              {Map.put(hv_list, loc, new_loc_data), updated_mv_list}

            {:direct, from, _} ->
              %{value: value} = Map.get(hv_list, from)

              {location_data, updated_mv_list} = Map.pop(mv_list, loc)

              new_loc_data = Map.update!(location_data, :value, fn _ -> value end)

              {Map.put(hv_list, loc, new_loc_data), updated_mv_list}

            _ ->
              {hv_list, mv_list}
          end

        # case operation do
        #  
        # end
        false ->
          {hv_list, mv_list}
      end
    end)
    |> process_sets()
  end
end

defmodule UInt16 do
  @mask 0xFFFF

  def wrap(n), do: Bitwise.band(n, @mask)

  def bit_and(a, b), do: wrap(Bitwise.band(a, b))
  def bit_or(a, b), do: wrap(Bitwise.bor(a, b))
  def bit_not(a), do: wrap(Bitwise.bnot(a))

  def shl(a, count) when is_integer(count) and count >= 0 do
    value = wrap(a)

    if count >= 16 do
      0
    else
      wrap(Bitwise.bsl(value, count))
    end
  end

  def shr(a, count) when is_integer(count) and count >= 0 do
    value = wrap(a)

    if count >= 16 do
      0
    else
      Bitwise.bsr(value, count)
    end
  end
end
