package com.escalonados.gestioninventario.controlador;

import com.escalonados.gestioninventario.App;
import javafx.fxml.FXML;

public abstract class ControladorBase {

    @FXML
    public void volver() {
        App.cambiarPantalla("principal");
    }

    @FXML
    public void cerrarSesion() {
        App.cambiarPantalla("acceso");
    }
}
