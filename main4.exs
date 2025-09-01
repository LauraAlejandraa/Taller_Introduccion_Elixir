defmodule Salario do
  @moduledoc """
  Modulo que devuelve el ingreso total
  de un trabajador.
  """

  def main do
    nombre = Util.input("Ingrese el nombre del empleado: ", :string)
    salario_base = Util.input("Ingrese el salario base: ", :float)
    horas_extras = Util.input("Ingrese las horas extras trabajadas: ", :integer)

    salario_total = calcular_salario_total(salario_base, horas_extras)

    "El salario total de #{nombre} es de $#{formatear(salario_total)}"
    |> Util.show_message()
  end

  # Cálculo del salario total
  def calcular_salario_total(salario_base, horas_extras) do
    valor_hora = salario_base / 160
    pago_extras = horas_extras * valor_hora * 1.5
    salario_base + pago_extras
  end

  # Formateo con 2 decimales y separador de miles
  defp formatear(numero) do
    numero
    |> (fn n -> :io_lib.format("~.2f", [n]) end).()
    |> List.to_string()
    |> String.replace(~r/(?<=\d)(?=(\d{3})+(?!\d))/, ",") #para ver mejor la separacion de un numero grande
  end
end

# Llamada al programa
Salario.main()
