module com.escalonados.gestioninventario {
    requires javafx.controls;
    requires javafx.fxml;


    opens com.escalonados.gestioninventario to javafx.fxml;
    exports com.escalonados.gestioninventario;
}