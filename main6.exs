defmodule Envio do
  @moduledoc """
  Modulo que devuelve el costo
  de envio de un paquete.
  """

  def main do
    cliente = Util.input("Ingrese el nombre del cliente: ", :string)
    peso = Util.input("Ingrese el peso del paquete en kg: ", :float)
    tipo_in = Util.input("Ingrese el tipo de envío (Económico, Express, Internacional): ", :string)

    tipo = normaliza_tipo(tipo_in)

    # Usando case con pattern matching
    costo =
      case tipo do
        "economico" -> peso * 5000
        "express" -> peso * 8000
        "internacional" ->
          if peso <= 5 do
            peso * 15000
          else
            peso * 12000
          end
        _ -> 0
      end

    # Mostrar el mensaje
    "Cliente #{cliente} envía paquete de #{peso} kg por #{presenta_tipo(tipo)} con costo total $#{formatear(costo)}"
    |> Util.show_message()

    # Retornar la tupla
    {cliente, peso, presenta_tipo(tipo), costo}
  end

  # Normalización del tipo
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

  defp presenta_tipo("economico"), do: "Económico"
  defp presenta_tipo("express"), do: "Express"
  defp presenta_tipo("internacional"), do: "Internacional"
  defp presenta_tipo(otro), do: String.capitalize(otro)

  # Formateo
  defp formatear(n) when is_integer(n),
    do: n |> Integer.to_string() |> separador_miles(".")

  defp formatear(n) when is_float(n),
    do: n |> round() |> Integer.to_string() |> separador_miles(".")

  defp separador_miles(str, sep \\ ".") do
    Regex.replace(~r/\B(?=(\d{3})+(?!\d))/, str, sep)
  end
end

# Ejecutar
Envio.main()
