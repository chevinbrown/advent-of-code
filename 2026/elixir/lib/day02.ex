defmodule Aoc.Day02 do
  @colors "roygbv" |> String.graphemes() |> Enum.with_index() |> Map.new()

  def p1(input), do: input |> parse() |> walk()

  # Greedy empties the current color (6 each), then steps back to the nearest color left.
  def p2(input) do
    program = parse(input)
    stops = Enum.filter([0, 5, 4, 3, 2, 1], &(&1 in program))
    walk(stops) + 6 * (length(program) - length(stops))
  end

  defp walk(stops) do
    stops
    |> Enum.reduce({0, 0}, fn b, {a, total} -> {b, total + distance(a, b)} end)
    |> elem(1)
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
