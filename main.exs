defmodule Main do
  @moduledoc """
  Modulo que devuelve y calcula el rendimiento
  de un vehiculo.
  """

  def main do
    nombre = Util.input("Ingrese su nombre: ", :string)
    distancia = Util.input("Ingrese la distancia recorrida en KM: ", :float)
    combustible_consumido = Util.input("Ingrese el combustible consumido en litros: ", :float)

    rendimiento_vehiculo = calcular_rendimiento(distancia, combustible_consumido)

    "Bienvenido #{nombre}, el rendimiento de su vehículo es de: #{Float.round(rendimiento_vehiculo, 2)} KM/L"
    |> Util.show_message()
  end

  #metodo para calcular el rendimiento
  def calcular_rendimiento(distancia, combustible_consumido) do
    distancia / combustible_consumido
  end
end

# Llamada al programa principal
Main.main()
