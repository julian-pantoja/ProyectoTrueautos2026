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
                   + "(placa_vehiculo, tipo_vehiculo, descripcion_falla, estado, fecha_ingreso) "
                   + "VALUES (?, ?, ?, ?, ?)";

        try (Connection conn = Conexion.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, orden.getPlacaVehiculo().trim().toUpperCase());
            ps.setString(2, orden.getTipoVehiculo());
            ps.setString(3, orden.getDescripcionFalla().trim());
            ps.setString(4, orden.getEstado());
            ps.setDate(5, Date.valueOf(orden.getFechaIngreso()));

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
        String sql = "SELECT id_orden, placa_vehiculo, tipo_vehiculo, "
                   + "descripcion_falla, estado, fecha_ingreso "
                   + "FROM ordenes_servicio ORDER BY id_orden DESC";

        try (Connection conn = Conexion.conectar();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                OrdenServicio orden = new OrdenServicio();
                orden.setIdOrden(rs.getInt("id_orden"));
                orden.setPlacaVehiculo(rs.getString("placa_vehiculo"));
                orden.setTipoVehiculo(rs.getString("tipo_vehiculo"));
                orden.setDescripcionFalla(rs.getString("descripcion_falla"));
                orden.setEstado(rs.getString("estado"));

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
