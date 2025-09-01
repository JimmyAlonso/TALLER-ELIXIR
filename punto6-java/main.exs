defmodule Main do
  def main do
    try do
      cliente = Util.input_data("Nombre del cliente: ")
      peso_str = Util.input_data("Peso del paquete (kg): ")
      tipo_envio = Util.input_data("Tipo de envío (Económico, Express, Internacional): ")

      case Util.to_float(peso_str) do
        {:ok, peso} ->
          costo = Util.calcular_costo(peso, tipo_envio)
          tupla = {cliente, peso, tipo_envio, costo}

          mensaje = """
          Cliente: #{cliente}
          Peso: #{Float.round(peso, 2)} kg
          Tipo de envío: #{tipo_envio}
          Costo total: $#{costo}
          """

          Util.show_message(mensaje, :string)
          tupla

        {:error, motivo} ->
          Util.show_message("Error: #{motivo}", :string)
          {:error, motivo}
      end
    rescue
      e ->
        Util.show_message("Ocurrió un error: #{Exception.message(e)}", :string)
        {:error, Exception.message(e)}
    end
  end
end

Main.main()
