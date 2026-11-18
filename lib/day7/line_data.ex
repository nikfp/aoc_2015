defmodule Day7.LineData do
  @enforce_keys [:operation]
  defstruct [:operation, value: nil, required_entries: []]
end
