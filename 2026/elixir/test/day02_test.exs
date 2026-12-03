defmodule Aoc.Day02Test do
  use ExUnit.Case, async: true
  import Aoc.Day02

  for {program, distance} <- [obbvb: 16, roygbv: 11, vbgyor: 30, vvvvvv: 35] do
    test "p1 #{program}", do: assert(p1(unquote("#{program}\n")) == unquote(distance))
  end

  for {program, distance} <- [rybryb: 32, vrvbvg: 33, groovyyoyo: 55, roygbvroygbvroygbv: 103] do
    test "p2 #{program}", do: assert(p2(unquote("#{program}\n")) == unquote(distance))
  end
end
