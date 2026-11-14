package controlador;

import modelo.VehiculoDAO;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(name = "VehiculoServlet", urlPatterns = {"/VehiculoServlet"})
public class VehiculoServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        VehiculoDAO dao = new VehiculoDAO();
        java.util.List<modelo.Vehiculo> listaVehiculos = dao.listarVehiculos();
        
        // Enviamos la lista hacia la vista JSP
        request.setAttribute("vehiculos", listaVehiculos);
        
        // Redirigimos al JSP
        request.getRequestDispatcher("listarVehiculos.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        
        String placa = request.getParameter("placa");
        String modelo = request.getParameter("modelo");
        String tipoMotor = request.getParameter("tipoMotor");
        String cliente = request.getParameter("cliente");
        String estado = request.getParameter("estado");
        
        VehiculoDAO dao = new VehiculoDAO();
        dao.registrarVehiculo(placa, modelo, tipoMotor, cliente, estado);
        
        try (PrintWriter out = response.getWriter()) {
            out.println("<!DOCTYPE html>");
            out.println("<html><head><title>Registro Exitoso</title></head><body>");
            out.println("<h1>¡Vehículo Registrado Exitosamente en TRUEAUTOS!</h1>");
            out.println("<p>Datos procesados mediante método <b>POST</b>:</p>");
            out.println("<ul>");
            out.println("<li><b>Placa:</b> " + placa + "</li>");
            out.println("<li><b>Modelo:</b> " + modelo + "</li>");
            out.println("<li><b>Tipo de Motor:</b> " + tipoMotor + "</li>");
            out.println("<li><b>Cliente:</b> " + cliente + "</li>");
            out.println("<li><b>Estado:</b> " + estado + "</li>");
            out.println("</ul>");
            out.println("<br><a href='index.html'>Registrar otro vehículo</a> | <a href='VehiculoServlet'>Ver listado (GET)</a>");
            out.println("</body></html>");
        }
    }
}
