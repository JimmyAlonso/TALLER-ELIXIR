defmodule Main do
  @moduledoc """
  Programa principal: Cálculo del Salario de un Empleado.
  """

  # Conversión segura a float (soporta enteros y decimales con . o ,)
  defp safe_to_float(input) do
    val = String.trim(input) |> String.replace(",", ".")
    cond do
      val == "" -> 0.0
      String.contains?(val, ".") -> String.to_float(val)
      true -> String.to_integer(val) * 1.0
    end
  end

  # Conversión segura a entero
  defp safe_to_int(input) do
    val = String.trim(input)
    if val == "" do
      0
    else
      String.to_integer(val)
    end
  end

  def main() do
    # 1. Nombre del empleado
    employee = Util.input_data("Ingrese el nombre del empleado:")

    # 2. Salario base (real)
    base_salary =
      Util.input_data("Ingrese el salario base:")
      |> safe_to_float()

    # 3. Número de horas extras (entero)
    extra_hours =
      Util.input_data("Ingrese el número de horas extras trabajadas:")
      |> safe_to_int()

    # 4. Calcular valor hora normal y extra
    normal_hour_value = base_salary / 160   # asumiendo 160 horas al mes
    extra_hour_value = normal_hour_value * 1.5

    # 5. Calcular salario total
    total_salary = base_salary + (extra_hours * extra_hour_value)

    # 6. Mostrar resultados
    message =
      "El salario total de #{employee} es de $" <>
      "#{:erlang.float_to_binary(total_salary, decimals: 2)}."

    Util.show_message(message)
  end
end

Main.main()
