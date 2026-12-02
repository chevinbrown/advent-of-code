defmodule Aoc.Day01 do
  def p1(ids) do
    ids
    |> String.split()
    |> Enum.map(&String.to_integer/1)
    |> Enum.frequencies()
    |> Enum.sort_by(fn {id, freq} -> {freq, id} end, :desc)
    |> Enum.take(3)
    |> Enum.map(&elem(&1, 0))
    |> Enum.product()
  end

  def p2(input) do
    input |> parse()
  end

  defp parse(input), do: String.split(input, "\n", trim: true)
end
