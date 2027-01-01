defmodule Vygotsky.CoreComponents do
  @moduledoc false
  use Phoenix.Component

  import Phoenix.HTML, only: [raw: 1]

  attr :href, :string, required: true
  attr :rest, :global
  slot :inner_block, required: true

  @doc """
  Title link.
  """
  def ta(assigns) do
    ~H"""
    <b {@rest}><a href={@href}>{render_slot(@inner_block)}</a></b>
    """
  end

  attr :href, :string, required: true
  attr :class, :string, default: nil
  attr :rest, :global
  slot :inner_block, required: true

  @doc """
  List item link.
  """
  def la(assigns) do
    ~H"""
    <li {@rest}><a href={@href} class={@class}>{render_slot(@inner_block)}</a></li>
    """
  end

  attr :src, :string, required: true
  attr :alt, :string, default: ""
  attr :rest, :global

  @doc """
  Animated old-school 88x31 button.
  """
  def badge(assigns) do
    ~H"""
    <img src={@src} alt={@alt} width="88" height="31" {@rest} />
    """
  end

  def style(assigns), do: inline("style", assigns)
  def script(assigns), do: inline("script", assigns)

  defp inline(tag, assigns) do
    content =
      ~H"{render_slot(@inner_block)}"
      |> Phoenix.HTML.Safe.to_iodata()
      |> IO.iodata_to_binary()

    Vygotsky.CSP.allow!(tag, assigns.host, assigns.path, content)

    assigns = assign(assigns, :html, raw("<#{tag}>#{content}</#{tag}>"))
    ~H"{@html}"
  end
end