defmodule Day14.Part1 do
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
    |> Enum.map(fn rd ->
      reindeer_running(rd, 2503, 0)
    end)
    |> Enum.max()
  end

  def reindeer_resting(
        %{rest: time} = reindeer,
        seconds_remaining,
        distance_travelled
      ) do
    if seconds_remaining <= time do
      distance_travelled
    else
      reindeer_running(
        reindeer,
        seconds_remaining - time,
        distance_travelled
      )
    end
  end

  def reindeer_running(
        %{run: {speed, time}} = reindeer,
        seconds_remaining,
        distance_travelled
      ) do
    if seconds_remaining <= time do
      added_distance = seconds_remaining * speed
      distance_travelled + added_distance
    else
      added_distance = time * speed

      reindeer_resting(
        reindeer,
        seconds_remaining - time,
        distance_travelled + added_distance
      )
    end
  end
end
