package com.escalonados.gestioninventario.controlador;

import com.escalonados.gestioninventario.App;
import javafx.fxml.FXML;

public class PrincipalController extends ControladorBase{

    @FXML public void irInventario() {
        App.cambiarPantalla("inventario");
    }

    @FXML public void irUsuarios() {
        App.cambiarPantalla("usuarios");
    }
    @FXML public void irPrestamos() {
        App.cambiarPantalla("prestamos");
    }
    @FXML public void irIncidencias() {
        App.cambiarPantalla("incidencias");
    }
    @FXML public void irInformes() {
        App.cambiarPantalla("informes");
    }


    public class InventarioController extends ControladorBase {


    }

    public class PrestamosController extends ControladorBase {


    }

    public class IncidenciasController extends ControladorBase {


    }

    public class InformesController extends ControladorBase {


    }
}
