package com.solucionesdigitales.trueautos.controlador;

import com.solucionesdigitales.trueautos.dao.UsuarioDAO;
import com.solucionesdigitales.trueautos.modelo.Usuario;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

/**
 * Controlador REST que expone los endpoints de registro e inicio de sesión
 * para el servicio web del proyecto TRUEAUTOS.
 */
@RestController
@RequestMapping("/api/usuarios")
public class UsuarioController {

    // Instancia de la capa DAO para consultar y registrar en MySQL
    private final UsuarioDAO usuarioDAO = new UsuarioDAO();

    /**
     * Endpoint POST para registrar un nuevo usuario recibiendo usuario y contraseña.
     * URL: POST http://localhost:8080/api/usuarios/registro
     */
    @PostMapping("/registro")
    public String registrar(@RequestParam String usuario, @RequestParam String contrasena) {
        // Validar que los datos obligatorios no lleguen vacíos o nulos
        if (usuario == null || usuario.isBlank() || contrasena == null || contrasena.isBlank()) {
            return "Error en el registro: debe ingresar usuario y contraseña.";
        }

        // Construir objeto modelo y delegar inserción a UsuarioDAO
        Usuario nuevoUsuario = new Usuario(usuario.trim(), contrasena);
        boolean registrado = usuarioDAO.registrarUsuario(nuevoUsuario);

        if (registrado) {
            return "Registro de usuario satisfactorio.";
        } else {
            return "Error al registrar el usuario (verifique que no exista previamente).";
        }
    }

    /**
     * Endpoint POST para iniciar sesión recibiendo usuario y contraseña.
     * URL: POST http://localhost:8080/api/usuarios/login
     */
    @PostMapping("/login")
    public String iniciarSesion(@RequestParam String usuario, @RequestParam String contrasena) {
        // Validar campos vacíos antes de consultar la base de datos
        if (usuario == null || usuario.isBlank() || contrasena == null || contrasena.isBlank()) {
            return "Error en la autenticación";
        }

        // Consultar validez de credenciales en MySQL
        boolean autenticado = usuarioDAO.iniciarSesion(usuario.trim(), contrasena);

        if (autenticado) {
            return "Autenticación satisfactoria";
        } else {
            return "Error en la autenticación";
        }
    }
}
