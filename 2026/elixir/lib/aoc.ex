defmodule Aoc do
  @year 2026
  @inputs Path.expand("../priv/inputs", __DIR__)

  def input(day) do
    path = Path.join(@inputs, "day#{pad(day)}.txt")
    if File.exists?(path), do: File.read!(path), else: download(day, path)
  end

  def run(day) do
    mod = Module.concat(Aoc, "Day#{pad(day)}")
    input = input(day)

    for part <- [:p1, :p2] do
      {usec, answer} = :timer.tc(mod, part, [input])
      {part, answer, "#{usec / 1000}ms"}
    end
  end

  def pad(day), do: day |> to_string() |> String.pad_leading(2, "0")

  defp download(day, path) do
    url = ~c"https://adventofcode.com/#{@year}/day/#{day}/input"

    headers = [
      {~c"cookie", ~c"session=#{System.fetch_env!("AOC_SESSION")}"},
      {~c"user-agent", ~c"aoc-elixir-input-fetcher"}
    ]

    ssl = [ssl: :httpc.ssl_verify_host_options(true)]

    {:ok, {{_, 200, _}, _, body}} =
      :httpc.request(:get, {url, headers}, ssl, body_format: :binary)

    File.mkdir_p!(@inputs)
    File.write!(path, body)
    body
  end
end
