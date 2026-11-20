defmodule Day12.Part2 do
  def run() do
    "./inputs/day12/run.json"
    |> File.read!()
    |> solve()
  end

  def solve(json_string) when is_bitstring(json_string) do
    JSON.decode(json_string)
    |> case do
      {:ok, json_struct} ->
        reduce_struct(json_struct)

      {:error, reason} ->
        IO.inspect(reason, label: "Error: ")
    end
  end

  def reduce_struct(json_struct) when is_list(json_struct) do
    Enum.map(json_struct, fn el ->
      reduce_struct(el)
    end)
    |> Enum.sum()
  end

  def reduce_struct(json_struct) when is_map(json_struct) do
    keys = Map.keys(json_struct)
    values = Map.values(json_struct)

    case "red" in keys or "red" in values do
      true ->
        0

      false ->
        Map.values(json_struct)
        |> Enum.map(fn el ->
          reduce_struct(el)
        end)
        |> Enum.sum()
    end
  end

  def reduce_struct(json_struct) when is_integer(json_struct) do
    json_struct
  end

  def reduce_struct(simple_string) do
    Integer.parse(simple_string)
    |> case do
      {num, _} -> num
      :error -> 0
    end
  end
end
