defmodule Temperatura do
  @moduledoc """
  Modulo que devuelve la temperatura
  en Fahrenheit y Kelvin.
  """

  def main do
    nombre = Util.input("Ingrese su nombre: ", :string)
    celsius = Util.input("Ingrese la temperatura en °C: ", :float)

    fahrenheit = convertir_a_fahrenheit(celsius)
    kelvin = convertir_a_kelvin(celsius)

    """
    #{nombre}, la temperatura es:
    - #{formatear(fahrenheit)} °F
    - #{formatear(kelvin)} K
    """
    |> Util.show_message()
  end

  # Fórmulas de conversión
  def convertir_a_fahrenheit(celsius), do: (celsius * 9/5) + 32
  def convertir_a_kelvin(celsius), do: celsius + 273.15

  # Función auxiliar para mostrar con 1 decimal
  defp formatear(numero) do
    :io_lib.format("~.1f", [numero]) |> List.to_string()
  end
end

# Llamada al programa
Temperatura.main()
