package controlador;

import java.io.IOException;
import java.time.LocalDate;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import modelo.OrdenServicio;
import modelo.OrdenServicioDAO;

/**
 * Controlador web encargado de gestionar el registro y consulta de órdenes
 * de servicio para vehículos híbridos y eléctricos en TRUEAUTOS.
 */
@WebServlet(name = "OrdenServicioServlet", urlPatterns = {"/OrdenServicioServlet"})
public class OrdenServicioServlet extends HttpServlet {

    private final OrdenServicioDAO ordenServicioDAO = new OrdenServicioDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<OrdenServicio> listaOrdenes = ordenServicioDAO.listarOrdenes();
        request.setAttribute("listaOrdenes", listaOrdenes);
        request.getRequestDispatcher("ordenesServicio.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        String placa = request.getParameter("placaVehiculo");
        String tipoVehiculo = request.getParameter("tipoVehiculo");
        String descripcionFalla = request.getParameter("descripcionFalla");

        if (placa == null || placa.trim().isEmpty()
                || descripcionFalla == null || descripcionFalla.trim().isEmpty()) {
            request.setAttribute("mensajeError", "Debes ingresar la placa y la descripción de la falla.");
            doGet(request, response);
            return;
        }

        OrdenServicio orden = new OrdenServicio();
        orden.setPlacaVehiculo(placa);
        orden.setTipoVehiculo((tipoVehiculo == null || tipoVehiculo.trim().isEmpty())
                ? "Hibrido (HEV)" : tipoVehiculo);
        orden.setDescripcionFalla(descripcionFalla);
        orden.setEstado("En diagnostico");
        orden.setFechaIngreso(LocalDate.now());

        boolean registrada = ordenServicioDAO.registrarOrden(orden);
        if (registrada) {
            response.sendRedirect("OrdenServicioServlet");
        } else {
            request.setAttribute("mensajeError", "No se pudo registrar la orden de servicio.");
            doGet(request, response);
        }
    }
}
