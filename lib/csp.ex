defmodule Vygotsky.CSP do
  @moduledoc false

  @store Path.join([File.cwd!(), "dist", ".vygotsky.csp"])

  def allow!(tag, host, path, content) do
    dest = Path.join([@store, host, tag, path])

    dest |> Path.dirname() |> File.mkdir_p!()
    File.write!(dest, hash(content))
  end

  def hashes(tag, host) do
    [@store, host, tag, "**", "*.heex"]
    |> Path.join()
    |> Path.wildcard()
    |> Enum.map(&File.read!/1)
    |> Enum.uniq()
    |> Enum.join(" ")
  end

  defp hash(content) do
    "'sha256-#{Base.encode64(:crypto.hash(:sha256, content))}'"
  end
end
