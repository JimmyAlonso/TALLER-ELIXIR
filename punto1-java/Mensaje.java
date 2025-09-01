import javax.swing.JOptionPane;

public class Mensaje {
    public static void main(String[] args) {
        if (args.length > 0 && args[0].equals("input")) {
            // Entrada de datos
            String message = args[1];
            String input = JOptionPane.showInputDialog(null, message);
            System.out.println(input);
        } else if (args.length > 0) {
            // Mostrar mensaje
            JOptionPane.showMessageDialog(null, args[0]);
        } else {
            JOptionPane.showMessageDialog(null, "No message provided.");
        }
    }
}
