defmodule Commands.PageSize do
  @behaviour Command

  @impl true
  def handle(database_file_path) do
    file = File.open!(database_file_path, [:read, :binary])

    res = IO.binread(file, 0)
    IO.inspect(res)
    IO.puts(:stderr, "Logs from your program will appear here!")

    # Skip the first 16 bytes of the header
    :file.position(file, 16)
    <<page_size::16>> = IO.binread(file, 2)
    {:ok, 103} = :file.position(file, {:bof, 103})
    <<table_count::unsigned-big-integer-size(16)>> = IO.binread(file, 2)
    IO.puts("number of tables: #{table_count}")
    IO.puts("database page size: #{page_size}")
  end
end
