defmodule Util do
  @moduledoc """
  Módulo de utilidades para interactuar con el usuario mediante Java (JOptionPane).
  """

  @doc """
  Muestra un mensaje en un cuadro de diálogo.
  """
  def show_message(message) do
    System.cmd("java", ["-cp", ".", "Mensaje", message])
  end

  @doc """
  Solicita al usuario un dato con un cuadro de entrada.
  Retorna el texto ingresado.
  """
  def input_data(prompt) do
    System.cmd("java", ["-cp", ".", "Mensaje", "input", prompt])
    |> elem(0)
    |> String.trim()
  end
end
