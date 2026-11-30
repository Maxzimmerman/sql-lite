defmodule Commands.PageSize do
  @behaviour Command

  @impl true
  def handle(database_file_path) do
    file = File.open!(database_file_path, [:read, :binary])

    page_size = get_page_size(file)
    table_count = get_table_count(file)

    IO.puts("database page size: #{page_size}")
    IO.puts("number of tables: #{table_count}")
  end

  defp get_page_size(file) do
    :file.position(file, 16)
    <<page_size::16>> = IO.binread(file, 2)

    page_size
  end

  defp get_table_count(file) do
    {:ok, 103} = :file.position(file, {:bof, 103})
    <<table_count::unsigned-big-integer-size(16)>> = IO.binread(file, 2)

    table_count
  end
end
