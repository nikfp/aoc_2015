defmodule Day7.Parser do
  alias Day7.LineData

  def parse(file) do
    file
    |> File.read!()
    |> String.split("\n")
    |> Enum.reject(&(&1 == ""))
    |> Enum.reduce(%{}, &parse_line/2)
  end

  def parse_line(line, map) do
    line
    |> String.split(" ")
    |> case do
      [num_string, _, target] ->
        Integer.parse(num_string)
        |> case do
          {val, _} ->
            Map.put(map, target, %LineData{
              value: val,
              operation: {:wire_signal, num_string, target}
            })

          :error ->
            Map.put(map, target, %LineData{
              value: nil,
              operation: {:direct, num_string, target},
              required_entries: [num_string]
            })
        end

      [input_a, "AND", input_b, _, target] ->
        Integer.parse(input_a)
        |> case do
          {val, _} ->
            Map.put(map, target, %LineData{
              operation: {:operator, val, :and, input_b, target},
              required_entries: [input_b]
            })

          :error ->
            Map.put(map, target, %LineData{
              operation: {:operator, input_a, :and, input_b, target},
              required_entries: [input_a, input_b]
            })
        end

      [input_a, "OR", input_b, _, target] ->
        Map.put(map, target, %LineData{
          operation: {:operator, input_a, :or, input_b, target},
          required_entries: [input_a, input_b]
        })

      [input, "LSHIFT", shift_count, _, target] ->
        shift_count =
          shift_count
          |> String.to_integer()

        Map.put(map, target, %LineData{
          operation: {:operator, input, :lshift, shift_count, target},
          required_entries: [input]
        })

      [input, "RSHIFT", shift_count, _, target] ->
        shift_count =
          shift_count
          |> String.to_integer()

        Map.put(map, target, %LineData{
          operation: {:operator, input, :rshift, shift_count, target},
          required_entries: [input]
        })

      ["NOT", input, _, target] ->
        Map.put(map, target, %LineData{
          operation: {:not, input, target},
          required_entries: [input]
        })

      _val ->
        map
    end
  end
end
