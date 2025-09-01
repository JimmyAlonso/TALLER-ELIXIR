defmodule Main do
  @moduledoc """
  Programa principal: Registro de Vehículos en un Peaje.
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

  def main() do
    # 1. Placa del vehículo
    plate = Util.input_data("Ingrese la placa del vehículo:")

    # 2. Tipo de vehículo
    type = Util.input_data("Ingrese el tipo de vehículo (Carro, Moto, Camión):")
            |> String.capitalize()

    # 3. Peso del vehículo (toneladas)
    weight =
      Util.input_data("Ingrese el peso del vehículo en toneladas:")
      |> safe_to_float()

    # 4. Calcular tarifa según el tipo
    tariff =
      case type do
        "Carro" -> 10000
        "Moto" -> 5000
        "Camión" ->
          20000 + trunc((weight - 1) * 2000)
        _ -> 0
      end

    # 5. Retornar tupla y mostrar mensaje
    result = {plate, type, tariff}

    message =
      "Vehículo #{plate} (#{type}) debe pagar $" <>
      "#{:erlang.integer_to_binary(tariff)}."

    Util.show_message(message)

    result
  end
end

Main.main()
