package com.solucionesdigitales.trueautos.modelo;
import com.solucionesdigitales.trueautos.modelo.Usuario;

/**
 * Clase modelo que representa un usuario dentro del sistema TRUEAUTOS.
 */
public class Usuario {

    // Identificador único del usuario en la base de datos
    private int idUsuario;
    // Nombre de usuario utilizado para iniciar sesión
    private String usuario;
    // Contraseña asociada al usuario
    private String contrasena;

    // Constructor vacío requerido para instanciación estándar
    public Usuario() {
    }

    // Constructor con parámetros para crear un usuario con credenciales
    public Usuario(String usuario, String contrasena) {
        this.usuario = usuario;
        this.contrasena = contrasena;
    }

    // Constructor completo incluyendo el identificador
    public Usuario(int idUsuario, String usuario, String contrasena) {
        this.idUsuario = idUsuario;
        this.usuario = usuario;
        this.contrasena = contrasena;
    }

    // Obtiene el ID del usuario
    public int getIdUsuario() {
        return idUsuario;
    }

    // Asigna el ID del usuario
    public void setIdUsuario(int idUsuario) {
        this.idUsuario = idUsuario;
    }

    // Obtiene el nombre de usuario
    public String getUsuario() {
        return usuario;
    }

    // Asigna el nombre de usuario
    public void setUsuario(String usuario) {
        this.usuario = usuario;
    }

    // Obtiene la contraseña del usuario
    public String getContrasena() {
        return contrasena;
    }

    // Asigna la contraseña del usuario
    public void setContrasena(String contrasena) {
        this.contrasena = contrasena;
    }
}
