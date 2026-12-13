package com.solucionesdigitales.trueautos.dao;

import com.solucionesdigitales.trueautos.modelo.Usuario;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

/**
 * Clase DAO encargada de gestionar el registro y la validación de usuarios
 * contra la base de datos MySQL de TRUEAUTOS.
 */
public class UsuarioDAO {

    // Parámetros de conexión alineados con application.properties
    private static final String URL = "jdbc:mysql://localhost:3306/trueautos_db?useSSL=false&serverTimezone=America/Bogota&allowPublicKeyRetrieval=true";
    private static final String USER = "root";
    private static final String PASSWORD = "";

    /**
     * Obtiene una conexión activa hacia la base de datos MySQL.
     */
    private Connection obtenerConexion() throws SQLException {
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }

    /**
     * Registra un nuevo usuario en la tabla usuarios.
     * Retorna true si el registro se guarda correctamente y false si ocurre un error.
     */
    public boolean registrarUsuario(Usuario nuevoUsuario) {
        String sql = "INSERT INTO usuarios (usuario, contrasena) VALUES (?, ?)";

        try (Connection con = obtenerConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {

            // Asignar valores a los parámetros de la consulta preparada
            ps.setString(1, nuevoUsuario.getUsuario());
            ps.setString(2, nuevoUsuario.getContrasena());

            // Ejecutar inserción y verificar que se afectó al menos una fila
            int filasInsertadas = ps.executeUpdate();
            return filasInsertadas > 0;

        } catch (SQLException e) {
            System.err.println("Error al registrar usuario: " + e.getMessage());
            return false;
        }
    }

    /**
     * Valida si existen un usuario y una contraseña coincidentes en la tabla usuarios.
     * Retorna true si las credenciales son válidas, o false en caso contrario.
     */
    public boolean iniciarSesion(String usuario, String contrasena) {
        String sql = "SELECT id_usuario FROM usuarios WHERE usuario = ? AND contrasena = ?";

        try (Connection con = obtenerConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {

            // Asignar credenciales recibidas a los marcadores de posición
            ps.setString(1, usuario);
            ps.setString(2, contrasena);

            // Ejecutar consulta y comprobar si existe coincidencia
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }

        } catch (SQLException e) {
            System.err.println("Error al validar credenciales: " + e.getMessage());
            return false;
        }
    }
}

