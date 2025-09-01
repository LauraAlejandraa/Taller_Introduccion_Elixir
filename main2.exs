defmodule Inventario do
   @moduledoc """
  Modulo que devuelve y calcula la cantidad
  y valor de libros.
  """

  def main do
    titulo = Util.input("Ingrese el título del libro: ", :string)
    cantidad = Util.input("Ingrese la cantidad de unidades disponibles: ", :integer)
    precio_unitario = Util.input("Ingrese el precio unitario del libro: ", :float)

    valor_total = calcular_valor_total(cantidad, precio_unitario)

    """
    Librería Lauris
    ----------------------------
    Título: #{titulo}
    Cantidad disponible: #{cantidad}
    Precio unitario: $#{formatear(precio_unitario)}
    Valor total del inventario: $#{formatear(valor_total)}
    """
    |> Util.show_message()
  end

  # Metodo para calcular el valor total
  def calcular_valor_total(cantidad, precio_unitario) do
    cantidad * precio_unitario
  end

  # Función auxiliar para formatear floats a 2 decimales (investigacion aparte)
  defp formatear(numero) do
    :io_lib.format("~.2f", [numero]) |> List.to_string()
  end
end

# Llamada al programa
Inventario.main()
