defmodule Day14.Part2 do
  @run_seconds 1000
  def run() do
    reindeer = [
      %{
        name: "comet",
        run: {14, 10},
        rest: 127
      },
      %{
        name: "dancer",
        run: {16, 11},
        rest: 162
      }
    ]

    reindeer
    |> track_reindeer(@run_seconds)
  end

  def track_reindeer(reindeer, run_seconds) do
    [comet_map, dancer_map] =
      Enum.map(reindeer, fn rd ->
        reindeer_running(rd, 0, run_seconds - 1, %{}, 0)
      end)

    {left, right} =
      1..run_seconds
      |> Enum.reduce({0, 0}, fn pos, {comet_score, dancer_score} ->
        comet_pos = Map.fetch!(comet_map, pos)
        dancer_pos = Map.fetch!(dancer_map, pos)

        case comet_pos do
          pos when pos < dancer_pos -> {comet_score, dancer_score + 1}
          pos when pos == dancer_pos -> {comet_score + 1, dancer_score + 1}
          pos when pos > dancer_pos -> {comet_score + 1, dancer_score}
        end
      end)

    # max(left, right) - min(left, right)
  end

  def reindeer_running(
        %{run: {speed, time}} = reindeer,
        run_seconds,
        total_seconds,
        distance_map,
        starting_distance
      ) do
    runtime =
      total_seconds - run_seconds

    if runtime < time do
      {new_map, _, _} =
        run_seconds..total_seconds
        |> Enum.reduce({distance_map, run_seconds, starting_distance}, fn el,
                                                                          {map, counter, distance} ->
          new_counter = counter + 1
          new_distance = distance + speed
          new_map = Map.put(map, el + 1, new_distance)

          {new_map, new_counter, new_distance}
        end)

      new_map
    else
      new_total_seconds = run_seconds + time - 1

      {new_map, new_counter, new_distance} =
        run_seconds..new_total_seconds
        |> Enum.reduce({distance_map, run_seconds, starting_distance}, fn el,
                                                                          {map, counter, distance} ->
          new_counter = counter + 1
          new_distance = distance + speed
          new_map = Map.put(map, el + 1, new_distance)

          {new_map, new_counter, new_distance}
        end)

      reindeer_resting(reindeer, new_counter, total_seconds, new_map, new_distance)
    end
  end

  def reindeer_resting(
        %{rest: time} = reindeer,
        run_seconds,
        total_seconds,
        distance_map,
        starting_distance
      ) do
    rest_time = total_seconds - run_seconds

    if rest_time < time do
      {new_map, _} =
        run_seconds..total_seconds
        |> Enum.reduce({distance_map, run_seconds}, fn el, {map, counter} ->
          new_counter = counter + 1
          new_map = Map.put(map, el + 1, starting_distance)

          {new_map, new_counter}
        end)

      new_map
    else
      new_run_seconds = run_seconds + time

      {new_map, new_counter} =
        run_seconds..(new_run_seconds - 1)
        |> Enum.reduce({distance_map, run_seconds}, fn el, {map, counter} ->
          new_counter = counter + 1
          new_map = Map.put(map, el + 1, starting_distance)

          {new_map, new_counter}
        end)

      reindeer_running(reindeer, new_counter, total_seconds, new_map, starting_distance)
    end
  end
end
