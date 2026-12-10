defmodule Commands.Tables do
  @behaviour Command

  @impl true
  def handle(database_file_path) do
    file = File.open!(database_file_path, [:read, :binary])

    IO.inspect(get_table_names(file))
  end

  defp get_table_names(file) do
    IO.inspect(file)
  end
end
