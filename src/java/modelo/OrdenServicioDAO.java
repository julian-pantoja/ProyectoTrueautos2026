package modelo;

import conexion.Conexion;
import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

/**
 * Clase de acceso a datos (DAO) para gestionar las operaciones SQL
 * sobre la tabla ordenes_servicio en TRUEAUTOS.
 */
public class OrdenServicioDAO {

    /**
     * Registra una nueva orden de servicio en MySQL.
     *
     * @param orden objeto con los datos de la orden a guardar
     * @return true si el registro fue exitoso; false si ocurrió un error
     */
    public boolean registrarOrden(OrdenServicio orden) {
        String sql = "INSERT INTO ordenes_servicio "
                + "(numero_orden, placa_vehiculo, descripcion_servicio, tecnico_asignado, estado_orden, fecha_ingreso, costo_estimado) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?)";

        try (Connection conn = Conexion.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            String numeroOrden = "ORD-" + (System.currentTimeMillis() % 100000);
            String tipoVehiculo = (orden.getTipoVehiculo() == null || orden.getTipoVehiculo().trim().isEmpty())
                    ? "Híbrido (HEV)" : orden.getTipoVehiculo().trim();
            String descripcionCompleta = "[" + tipoVehiculo + "] " + orden.getDescripcionFalla().trim();
            String estado = (orden.getEstado() == null || orden.getEstado().trim().isEmpty())
                    ? "Pendiente" : orden.getEstado().trim();
            Date fechaSql = (orden.getFechaIngreso() != null)
                    ? Date.valueOf(orden.getFechaIngreso())
                    : new Date(System.currentTimeMillis());

            ps.setString(1, numeroOrden);
            ps.setString(2, orden.getPlacaVehiculo().trim().toUpperCase());
            ps.setString(3, descripcionCompleta);
            ps.setString(4, "Por asignar");
            ps.setString(5, estado);
            ps.setDate(6, fechaSql);
            ps.setDouble(7, 0.00);

            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("Error al registrar orden de servicio: " + e.getMessage());
            return false;
        }
    }

    /**
     * Consulta todas las órdenes de servicio registradas.
     *
     * @return lista de órdenes ordenadas por id descendente
     */
    public List<OrdenServicio> listarOrdenes() {
        List<OrdenServicio> lista = new ArrayList<>();
        String sql = "SELECT id, numero_orden, placa_vehiculo, descripcion_servicio, tecnico_asignado, estado_orden, fecha_ingreso "
                + "FROM ordenes_servicio ORDER BY id DESC";

        try (Connection conn = Conexion.conectar();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                OrdenServicio orden = new OrdenServicio();
                orden.setIdOrden(rs.getInt("id"));
                orden.setPlacaVehiculo(rs.getString("placa_vehiculo"));

                String descCompleta = rs.getString("descripcion_servicio");
                if (descCompleta != null && descCompleta.startsWith("[") && descCompleta.contains("] ")) {
                    int finCorchete = descCompleta.indexOf("] ");
                    orden.setTipoVehiculo(descCompleta.substring(1, finCorchete));
                    orden.setDescripcionFalla(descCompleta.substring(finCorchete + 2));
                } else {
                    orden.setTipoVehiculo("Híbrido (HEV)");
                    orden.setDescripcionFalla(descCompleta);
                }

                orden.setEstado(rs.getString("estado_orden"));

                Date fechaSql = rs.getDate("fecha_ingreso");
                if (fechaSql != null) {
                    orden.setFechaIngreso(fechaSql.toLocalDate());
                }
                lista.add(orden);
            }
        } catch (SQLException e) {
            System.err.println("Error al consultar órdenes de servicio: " + e.getMessage());
        }
        return lista;
    }
}
