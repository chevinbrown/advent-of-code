defmodule Aoc.Day01 do
  def p1(ids), do: product_of_top3(ids, :desc)
  def p2(ids), do: product_of_top3(ids, :asc)

  defp product_of_top3(ids, order) do
    ids
    |> String.split()
    |> Enum.map(&String.to_integer/1)
    |> Enum.frequencies()
    |> Enum.sort_by(fn {id, freq} -> {freq, id} end, order)
    |> Enum.take(3)
    |> Enum.map(&elem(&1, 0))
    |> Enum.product()
  end
end
