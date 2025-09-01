defmodule Util do
  @moduledoc """
  Utility module for input/output and calculations.
  """

  def show_message(message, :string) do
    System.cmd("java", ["-cp", ".", "Mensaje", message])
  end

  def input_data(data) do
    System.cmd("java", ["-cp", ".", "Mensaje", "input", data])
    |> elem(0)
    |> String.trim()
  end

  def to_float(str) do
    case Float.parse(str) do
      {num, _} -> {:ok, num}
      :error -> {:error, "No es un número válido."}
    end
  end

  def calcular_costo(peso, tipo_envio) do
    tarifa = tarifa_por_tipo(peso, tipo_envio)
    round(tarifa * peso)
  end

  def tarifa_por_tipo(peso, tipo_envio) do
    case String.downcase(tipo_envio) do
      "económico" -> 5000
      "economico" -> 5000
      "express" -> 8000
      "internacional" ->
        cond do
          peso <= 5 -> 15000
          peso > 5 -> 12000
        end
      _ -> 0
    end
  end
end
