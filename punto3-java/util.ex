defmodule Util do
  @moduledoc """
  Utility module for displaying messages using Java.
  """

  @doc """
  Displays a message using a Java dialog.
  """
  def show_message(message, :string) do
    System.cmd("java", ["-cp", ".", "Mensaje", message])
  end

  @doc """
  DATA DE ENTRADA DESDE UN DIÁLOGO JAVA.
  """
  def input_data(data) do
    System.cmd("java", ["-cp", ".", "Mensaje", "input", data])
    |> elem(0)
    |> String.trim()
  end

  @doc """
  CONVIERTE UNA CADENA A NÚMERO DE PUNTO FLOTANTE.
  RETORNA {:ok, número} O {:error, mensaje_de_error}.
  """
  def to_float(str) do
    try do
      case Float.parse(str) do
        {num, _} -> {:ok, num}
        :error -> {:error, "No es un número válido."}
      end
    rescue
      _ -> {:error, "Error al convertir a número."}
    end
  end
end
