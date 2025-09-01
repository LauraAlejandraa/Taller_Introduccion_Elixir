defmodule Peaje do
  @moduledoc """
  Modulo que devuelve el peaje total
  de un vehiculo.
  """

  def main do
    placa = Util.input("Ingrese la placa del vehículo: ", :string)
    tipo_in = Util.input("Ingrese el tipo de vehículo (Carro, Moto, Camión): ", :string)
    peso = Util.input("Ingrese el peso del vehículo en toneladas: ", :float)

    tipo_key = normaliza_tipo(tipo_in)
    tarifa = calcular_tarifa(tipo_key, peso)

    "Vehículo #{placa} (#{presenta_tipo(tipo_key)}) debe pagar $#{formatear(tarifa)}"
    |> Util.show_message()

    # Retorna la tupla pedida
    {placa, presenta_tipo(tipo_key), tarifa}
  end

  # Tarifas
  def calcular_tarifa("carro", _peso), do: 10000.0
  def calcular_tarifa("moto", _peso), do: 5000.0
  def calcular_tarifa("camion", peso) when is_number(peso), do: 20000.0 + 2000.0 * peso
  def calcular_tarifa(_, _), do: 0.0

  # Normalización del tipo (acepta "camion"/"camión"/mayúsculas)
  defp normaliza_tipo(t) do
    t
    |> String.trim()
    |> String.downcase()
    |> String.replace("á","a")
    |> String.replace("é","e")
    |> String.replace("í","i")
    |> String.replace("ó","o")
    |> String.replace("ú","u")
  end

  defp presenta_tipo("carro"), do: "Carro"
  defp presenta_tipo("moto"), do: "Moto"
  defp presenta_tipo("camion"), do: "Camión"
  defp presenta_tipo(otro), do: String.capitalize(otro)

  # Formateo miles y sin decimales
  defp formatear(n) when is_integer(n),
    do: n |> Integer.to_string() |> separador_miles(",")

  defp formatear(n) when is_float(n),
    do: n |> round() |> Integer.to_string() |> separador_miles(",")

  defp separador_miles(str, sep \\ ",") do
    Regex.replace(~r/\B(?=(\d{3})+(?!\d))/, str, sep)
  end
end

# Ejecutar
Peaje.main()
