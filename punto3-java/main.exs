defmodule Main do
  def main do
    try do
      nombre = Util.input_data("Nombre de la persona: ")
      temp = Util.input_data("Temperatura en °C: ")

      case Util.to_float(temp) do
        {:ok, c} ->
          f = (c * 9 / 5) + 32
          k = c + 273.15
          msg = "#{nombre}, La temperatura es:\n- #{Float.round(f, 1)} °F\n- #{Float.round(k, 1)} K"
          Util.show_message(msg, :string)

        {:error, e} ->
          Util.show_message("Error: #{e}", :string)
      end
    rescue
      e -> Util.show_message("Ocurrió un error: #{Exception.message(e)}", :string)
    end
  end
end

Main.main()
