defmodule Aoc.Day02 do
  @colors "roygbv" |> String.graphemes() |> Enum.with_index() |> Map.new()

  def p1(input) do
    input
    |> parse()
    |> Enum.reduce({0, 0}, fn b, {a, total} -> {b, total + distance(a, b)} end)
    |> elem(1)
  end

  def p2(input) do
    input |> parse()
  end

  defp parse(input) do
    input
    |> String.trim()
    |> String.graphemes()
    |> Enum.map(&Map.fetch!(@colors, &1))
  end

  defp distance(a, b) do
    case Integer.mod(b - a, 6) do
      0 -> 6
      d -> d
    end
  end
end
