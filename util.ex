defmodule Util do
  @doc """
  Muestra un mensaje con JOptionPane (Java).
  """
  def show_message(message) do
    System.cmd("java", ["-cp", ".", "Mensaje", message])
  end

  # Recibir String
  def input(message, :string) do
    System.cmd("java", ["-cp", ".", "Mensaje", "input", message])
    |> elem(0)
    |> String.trim()
  end

  # Recibir Integer
  def input(message, :integer) do
    try do
      message
      |> input(:string)
      |> String.to_integer()
    rescue
      ArgumentError ->
        show_message("Error: Debe ingresar un número entero válido.")
        input(message, :integer)
    end
  end

  # Recibir Float
  def input(message, :float) do
    try do
      message
      |> input(:string)
      |> String.replace(",", ".")
      |> String.to_float()
    rescue
      ArgumentError ->
        show_message("Error: Debe ingresar un número decimal válido.")
        input(message, :float)
    end
  end
end
