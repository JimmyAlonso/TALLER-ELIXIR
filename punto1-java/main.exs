defmodule Main do
  @moduledoc """
  Programa principal: Cálculo de Consumo de Combustible.
  """

  # Función auxiliar para convertir string a float
  defp safe_to_float(input) do
    val = String.trim(input) |> String.replace(",", ".")

    cond do
      val == "" ->
        0.0

      String.contains?(val, ".") ->
        String.to_float(val)

      true ->
        String.to_integer(val) * 1.0
    end
  end

  def main() do
    # 1. Nombre del conductor
    driver = Util.input_data("Ingrese el nombre del conductor:")

    # 2. Distancia recorrida (real)
    distance =
      Util.input_data("Ingrese la distancia recorrida en kilómetros:")
      |> safe_to_float()

    # 3. Combustible consumido (real)
    fuel =
      Util.input_data("Ingrese la cantidad de combustible consumido en litros:")
      |> safe_to_float()

    # 4. Calcular rendimiento (evitar división por cero)
    performance =
      if fuel == 0.0 do
        0.0
      else
        distance / fuel
      end

    # 5. Mostrar resultados
    message =
      "El conductor #{driver} recorrió #{distance} km " <>
      "consumiendo #{fuel} L de combustible.\n" <>
      "El rendimiento del vehículo es de " <>
      "#{:erlang.float_to_binary(performance, decimals: 2)} km/L."

    Util.show_message(message)
  end
end

Main.main()
