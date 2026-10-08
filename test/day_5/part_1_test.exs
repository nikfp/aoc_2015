defmodule Day5.Part1Test do
  use ExUnit.Case
  alias Day5.Part1

  test "has_3_vowels?/1 returns true with 3 vowels" do
    assert Part1.has_3_vowels?("alala")
  end

  test "has_3_vowels?/1 returns false with only 2 vowels" do
    assert Part1.has_3_vowels?("lalal") == false
  end

  test "has_bad_strings?/1 returns true for aaab" do
    assert Part1.has_bad_strings?("aaab")
  end
  test "has_bad_strings?/1 returns false for aaa" do
    assert Part1.has_bad_strings?("aaa") == false
  end
end
