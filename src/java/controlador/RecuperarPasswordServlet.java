package controlador;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/RecuperarPasswordServlet")
public class RecuperarPasswordServlet extends HttpServlet {

    private static final String URL = "jdbc:mysql://localhost:3306/trueautos_db?useSSL=false&serverTimezone=UTC";
    private static final String USER = "root";
    private static final String PASS = "";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        String correo = request.getParameter("correo");
        String nuevaPassword = request.getParameter("nuevaPassword");
        String confirmarPassword = request.getParameter("confirmarPassword");

        if (correo == null || correo.trim().isEmpty()
                || nuevaPassword == null || nuevaPassword.trim().isEmpty()
                || confirmarPassword == null || confirmarPassword.trim().isEmpty()) {
            request.setAttribute("error", "Todos los campos son obligatorios.");
            request.getRequestDispatcher("recuperarPassword.jsp").forward(request, response);
            return;
        }

        correo = correo.trim();

        if (!nuevaPassword.equals(confirmarPassword)) {
            request.setAttribute("error", "La nueva contraseña y su confirmación no coinciden.");
            request.getRequestDispatcher("recuperarPassword.jsp").forward(request, response);
            return;
        }

        if (nuevaPassword.length() < 6 || nuevaPassword.length() > 50) {
            request.setAttribute("error", "La nueva contraseña debe tener entre 6 y 50 caracteres.");
            request.getRequestDispatcher("recuperarPassword.jsp").forward(request, response);
            return;
        }

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            String sql = "UPDATE usuarios SET password = ? WHERE correo = ?";

            try (Connection conn = DriverManager.getConnection(URL, USER, PASS);
                 PreparedStatement ps = conn.prepareStatement(sql)) {

                ps.setString(1, nuevaPassword);
                ps.setString(2, correo);

                int filas = ps.executeUpdate();
                if (filas > 0) {
                    request.setAttribute("mensaje", "Contraseña actualizada correctamente. Ya puedes iniciar sesión.");
                    request.getRequestDispatcher("login.jsp").forward(request, response);
                } else {
                    request.setAttribute("error", "No se encontró un usuario registrado con ese correo.");
                    request.getRequestDispatcher("recuperarPassword.jsp").forward(request, response);
                }
            }
        } catch (Exception e) {
            request.setAttribute("error", "Error al actualizar la contraseña: " + e.getMessage());
            request.getRequestDispatcher("recuperarPassword.jsp").forward(request, response);
        }
    }
}
