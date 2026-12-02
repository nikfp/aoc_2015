defmodule Day15.Parser do
  def parse(file, rejected_properties \\ []) do
    {labels_list, properties} =
      file
      |> File.read!()
      |> String.split("\n", trim: true)
      |> Enum.map(fn line ->
        [label | rest] =
          line
          |> String.split(" ")

        rest =
          rest
          |> Enum.chunk_every(2, 2, :discard)
          |> Enum.map(fn [property, number] ->
            number =
              number
              |> String.replace(",", "")
              |> String.to_integer()

            [property, number]
          end)

        {label, rest}
      end)
      |> Enum.reduce({[], %{}}, fn {label, properties}, {labels_list, map} ->
        return_map =
          properties
          |> Enum.reduce(map, fn [prop_label, count], inner_map ->
            Map.update(inner_map, prop_label, %{label => count}, fn update_map ->
              Map.put(update_map, label, count)
            end)
          end)

        {[label | labels_list], return_map}
      end)

    finished_properties =
      rejected_properties
      |> Enum.reduce(properties, fn prop, map ->
        Map.delete(map, prop)
      end)

    {labels_list, finished_properties}
  end
end
