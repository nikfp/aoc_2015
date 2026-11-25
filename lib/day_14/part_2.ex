defmodule Day14.Part2 do
  @race_time 2503

  def run() do
    "./inputs/day14/run.txt"
    |> File.read!()
    |> String.split("\n", trim: true)
    |> Enum.map(fn line ->
      [name, speed, fly, rest] =
        Regex.run(
          ~r/^(\w+) can fly (\d+) km\/s for (\d+) seconds, but then must rest for (\d+) seconds\./,
          line,
          capture: :all_but_first
        )

      %{
        name: name,
        speed: String.to_integer(speed),
        fly: String.to_integer(fly),
        rest: String.to_integer(rest)
      }
    end)
    |> part2()

    # Day14.Part2.get_inputs() |> Day14.Part2.part2() |> IO.inspect(label: "Part 2")
  end

  def get_inputs() do
    [
      %{
        name: "comet",
        speed: 14,
        fly: 10,
        rest: 127
      },
      %{
        name: "dancer",
        speed: 16,
        fly: 11,
        rest: 162
      }
    ]
  end

  # Distance after `t` seconds (same idea as part 1)
  def distance(%{speed: speed, fly: fly, rest: rest}, t) do
    cycle = fly + rest
    full = div(t, cycle)
    remainder = rem(t, cycle)
    speed * (full * fly + min(remainder, fly))
  end

  def part2(reindeer, time \\ @race_time) do
    initial = Map.new(reindeer, &{&1.name, 0})

    1..time
    |> Enum.reduce(initial, fn t, points ->
      distances = Enum.map(reindeer, &{&1.name, distance(&1, t)})
      lead = distances |> Enum.map(&elem(&1, 1)) |> Enum.max()

      distances
      |> Enum.filter(fn {_name, d} -> d == lead end)
      |> Enum.reduce(points, fn {name, _}, acc -> Map.update!(acc, name, &(&1 + 1)) end)
    end)
    |> Map.values()
    |> Enum.max()
  end
end
