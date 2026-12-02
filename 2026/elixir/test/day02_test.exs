defmodule Aoc.Day02Test do
  use ExUnit.Case, async: true
  import Aoc.Day02

  for {program, distance} <- [obbvb: 16, roygbv: 11, vbgyor: 30, vvvvvv: 35] do
    test "p1 #{program}", do: assert(p1(unquote("#{program}\n")) == unquote(distance))
  end
end
