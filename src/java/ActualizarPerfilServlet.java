package controlador;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/ActualizarPerfilServlet")
public class ActualizarPerfilServlet extends HttpServlet {

    private static final String URL = "jdbc:mysql://localhost:3306/trueautos_db?useSSL=false&serverTimezone=UTC";
    private static final String USER = "root";
    private static final String PASS = "";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json;charset=UTF-8");

        String nombre = valorSeguro(request.getParameter("nombre"));
        String rol = valorSeguro(request.getParameter("rol"));
        String telefono = valorSeguro(request.getParameter("telefono"));
        String correo = valorSeguro(request.getParameter("correo"));
        String ciudad = valorSeguro(request.getParameter("ciudad"));
        String direccion = valorSeguro(request.getParameter("direccion"));
        String area = valorSeguro(request.getParameter("area"));

        HttpSession sesion = request.getSession(true);
        String usuarioActual = (String) sesion.getAttribute("usuarioLogin");
        String correoAnterior = (String) sesion.getAttribute("usuarioCorreo");

        sesion.setAttribute("usuarioNombre", nombre);
        sesion.setAttribute("usuarioRol", rol);
        sesion.setAttribute("usuarioTelefono", telefono);
        sesion.setAttribute("usuarioCorreo", correo);
        sesion.setAttribute("usuarioCiudad", ciudad);
        sesion.setAttribute("usuarioDireccion", direccion);
        sesion.setAttribute("usuarioArea", area);

        boolean guardadoEnBd = false;
        String detalleBd = "Guardado en sesión";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection conn = DriverManager.getConnection(URL, USER, PASS)) {
                String sql;
                PreparedStatement ps;

                if (usuarioActual != null && !usuarioActual.trim().isEmpty()) {
                    sql = "UPDATE usuarios SET nombre = ?, rol = ?, correo = ? WHERE usuario = ?";
                    ps = conn.prepareStatement(sql);
                    ps.setString(1, nombre);
                    ps.setString(2, rol);
                    ps.setString(3, correo);
                    ps.setString(4, usuarioActual.trim());
                } else if (correoAnterior != null && !correoAnterior.trim().isEmpty()) {
                    sql = "UPDATE usuarios SET nombre = ?, rol = ?, correo = ? WHERE correo = ?";
                    ps = conn.prepareStatement(sql);
                    ps.setString(1, nombre);
                    ps.setString(2, rol);
                    ps.setString(3, correo);
                    ps.setString(4, correoAnterior.trim());
                } else {
                    sql = "UPDATE usuarios SET nombre = ?, rol = ? WHERE correo = ?";
                    ps = conn.prepareStatement(sql);
                    ps.setString(1, nombre);
                    ps.setString(2, rol);
                    ps.setString(3, correo);
                }

                try (ps) {
                    int filas = ps.executeUpdate();
                    guardadoEnBd = filas > 0;
                    detalleBd = guardadoEnBd ? "Actualizado en MySQL (trueautos_db)" : "Guardado en sesión";
                }
            }
        } catch (ClassNotFoundException | SQLException ex) {
            detalleBd = "Guardado en sesión";
        }

        try (PrintWriter out = response.getWriter()) {
            out.print("{\"ok\":true,\"bd\":" + guardadoEnBd + ",\"mensaje\":\"" + escaparJson(detalleBd) + "\"}");
        }
    }

    private String valorSeguro(String val) {
        return val == null ? "" : val.trim();
    }

    private String escaparJson(String texto) {
        return texto.replace("\\", "\\\\").replace("\"", "\\\"");
    }
}
