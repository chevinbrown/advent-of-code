defmodule Mix.Tasks.Aoc.New do
  @shortdoc "Generate a day module, its example test, and fetch the input: mix aoc.new 3"
  use Mix.Task
  import Mix.Generator

  @requirements ["app.start"]

  @impl true
  def run([day]) do
    dd = Aoc.pad(day)
    assigns = [mod: "Aoc.Day#{dd}"]

    create_file("lib/day#{dd}.ex", day_template(assigns))
    create_file("test/day#{dd}_test.exs", test_template(assigns))
    Aoc.input(day)
    Mix.shell().info("input cached for day #{dd}")
  end

  embed_template(:day, """
  defmodule <%= @mod %> do
    def p1(input) do
      input |> parse()
    end

    def p2(input) do
      input |> parse()
    end

    defp parse(input), do: String.split(input, "\\n", trim: true)
  end
  """)

  embed_template(:test, """
  defmodule <%= @mod %>Test do
    use ExUnit.Case, async: true
    import <%= @mod %>

    @example \"""
    \"""

    test "p1", do: assert(p1(@example) == nil)
    test "p2", do: assert(p2(@example) == nil)
  end
  """)
end
