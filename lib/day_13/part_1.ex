defmodule Day13.Part1 do
  alias Day13.Parser
  alias Day13.Solver

  def run_test() do
    "./inputs/day13/test.txt"
    |> Parser.parse()
    |> Solver.solve()
  end

  def run_prod() do
    "./inputs/day13/run.txt"
    |> Parser.parse()
    |> Solver.solve()
  end
end
