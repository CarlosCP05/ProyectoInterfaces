package com.escalonados.gestioninventario.controlador;

import com.escalonados.gestioninventario.App;
import javafx.fxml.FXML;
import javafx.scene.control.Label;
import javafx.scene.control.PasswordField;
import javafx.scene.control.TextField;

public class AccesoController {

    @FXML private TextField usuario;
    @FXML private PasswordField contraseña;
    @FXML private Label mensajeError;

    @FXML
    public void entrar() {
        App.cambiarPantalla("principal");
    }
}
