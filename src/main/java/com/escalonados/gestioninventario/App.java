package com.escalonados.gestioninventario;

import javafx.application.Application;
import javafx.fxml.FXMLLoader;
import javafx.scene.Parent;
import javafx.scene.Scene;
import javafx.stage.Stage;

import java.io.IOException;

public class App extends Application {

     private static Scene escena;


    @Override
    public void start(Stage stage) throws IOException {

        escena = new Scene(cargar("acceso"), 1280, 800);
        escena.getStylesheets().add(App.class.getResource("css/material.css").toExternalForm());
        stage.setTitle("Gran Libro de Registro Digital");
        stage.setScene(escena);
        stage.show();
    }

    public static void cambiarPantalla(String nombre) {
        try {
            escena.setRoot(cargar(nombre));
        } catch (IOException e) {
            throw new RuntimeException("No se puedo cargar la pantalla" + nombre, e);
        }
    }

    private static Parent cargar(String nombre) throws IOException {
        return FXMLLoader.load(App.class.getResource("vista/" + nombre + ".fxml"));
    }

    public static void main(String[] args) {
        launch();
    }
}
