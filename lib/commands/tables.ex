defmodule Commands.Tables do
  @behaviour Command

  @impl true
  def handle(args) do
    IO.inspect(args)
  end
end
