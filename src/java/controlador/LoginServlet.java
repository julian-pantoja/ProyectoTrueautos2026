package controlador;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    private static final String URL = "jdbc:mysql://localhost:3306/trueautos_db?useSSL=false&serverTimezone=UTC";
    private static final String USER = "root";
    private static final String PASS = "";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("login.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        String usuarioInput = request.getParameter("usuario");
        String password = request.getParameter("password");

        if (usuarioInput == null || usuarioInput.trim().isEmpty() || password == null || password.trim().isEmpty()) {
            request.setAttribute("error", "El usuario/correo y la contraseña son obligatorios.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }

        usuarioInput = usuarioInput.trim();

        if (usuarioInput.length() < 3 || usuarioInput.length() > 100) {
            request.setAttribute("error", "El usuario o correo debe tener entre 3 y 100 caracteres.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }

        if (password.length() < 6 || password.length() > 50) {
            request.setAttribute("error", "La contraseña debe tener entre 6 y 50 caracteres.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            String sql = "SELECT nombre, usuario, correo, rol FROM usuarios WHERE (usuario = ? OR correo = ?) AND password = ?";

            try (Connection conn = DriverManager.getConnection(URL, USER, PASS);
                 PreparedStatement ps = conn.prepareStatement(sql)) {

                ps.setString(1, usuarioInput);
                ps.setString(2, usuarioInput);
                ps.setString(3, password);

                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        HttpSession session = request.getSession();
                        session.setAttribute("usuarioNombre", rs.getString("nombre"));
                        session.setAttribute("usuarioLogin", rs.getString("usuario"));
                        session.setAttribute("usuarioCorreo", rs.getString("correo"));
                        session.setAttribute("usuarioRol", rs.getString("rol"));
                        response.sendRedirect("dashboard.jsp");
                    } else {
                        request.setAttribute("error", "Credenciales incorrectas. Verifica tu usuario/correo y contraseña.");
                        request.getRequestDispatcher("login.jsp").forward(request, response);
                    }
                }
            }
        } catch (Exception e) {
            request.setAttribute("error", "Error de conexión o consulta: " + e.getMessage());
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
}
