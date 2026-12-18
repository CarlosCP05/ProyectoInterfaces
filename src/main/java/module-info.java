module com.escalonados.gestioninventario {
    //Interfaz grafica
    requires javafx.controls;
    requires javafx.fxml;

    //Base de datos
    requires java.sql;
    requires org.xerial.sqlitejdbc;


    opens com.escalonados.gestioninventario.controlador to javafx.fxml;
    opens com.escalonados.gestioninventario.modelo to javafx.base;

    opens com.escalonados.gestioninventario to javafx.fxml;
    exports com.escalonados.gestioninventario;
}