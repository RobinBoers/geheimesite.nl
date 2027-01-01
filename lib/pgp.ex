defmodule PGP do
  @moduledoc false

  import Vygotsky, only: [sh!: 2, tmp!: 0]

  def sign!(text, key) do
    path = tmp!()

    File.write!(path, text)

    try do
      sh!("gpg", ["--batch", "--local-user", key, "--output", "-", "--clearsign", path]) <> "\n"
    after
      File.rm!(path)
    end
  end
end
