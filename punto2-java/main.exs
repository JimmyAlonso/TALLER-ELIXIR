defmodule Main do
  @moduledoc """
  Programa principal: Control de Inventario de una Librería.
  """

  def main() do
    # 1. Pedir título
    title = Util.input_data("Ingrese el título del libro:")

    # 2. Pedir cantidad (entero)
    quantity =
      Util.input_data("Ingrese la cantidad de unidades disponibles:")
      |> String.to_integer()

    # 3. Pedir precio unitario (real)
    price =
      Util.input_data("Ingrese el precio unitario:")
      |> String.to_float()

    # 4. Calcular valor total
    total = quantity * price

    # 5. Mostrar resultados
    message =
      "El libro \"#{title}\" tiene #{quantity} unidades, " <>
      "con un valor total de $#{:erlang.float_to_binary(total, decimals: 2)}."

    Util.show_message(message)
  end
end

Main.main()
