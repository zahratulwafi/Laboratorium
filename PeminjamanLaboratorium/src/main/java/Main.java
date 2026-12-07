import gui.LaboratoriumForm;

import javax.swing.SwingUtilities;

public class Main {
    public static void main(String[] args) {
        SwingUtilities.invokeLater(() -> {
            LaboratoriumForm form = new LaboratoriumForm();
            form.setVisible(true);
        });
    }
}
