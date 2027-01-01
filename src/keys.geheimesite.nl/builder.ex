defmodule Keys do
  @moduledoc false
  use Vygotsky.Builder

  copy_through "gpg"
  copy_through "ssh"
end
