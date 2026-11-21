package modelo;

import conexion.Conexion;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class VehiculoDAO {

    // 1. INSERTAR
    public void registrarVehiculo(String placa, String modelo, String tipoMotor, String cliente, String estado) {
        String sql = "INSERT INTO vehiculos (placa, modelo, tipo_motor, cliente, estado) VALUES (?, ?, ?, ?, ?)";
        try (Connection con = Conexion.conectar();
             PreparedStatement pst = con.prepareStatement(sql)) {
            pst.setString(1, placa);
            pst.setString(2, modelo);
            pst.setString(3, tipoMotor);
            pst.setString(4, cliente);
            pst.setString(5, estado);
            pst.executeUpdate();
            System.out.println("Vehículo registrado exitosamente en TRUEAUTOS.");
        } catch (SQLException e) {
            System.err.println("Error al registrar vehículo: " + e.getMessage());
        }
    }

    // 2. CONSULTAR
    public List<Vehiculo> listarVehiculos() {
        List<Vehiculo> lista = new ArrayList<>();
        String sql = "SELECT * FROM vehiculos";
        try (Connection con = Conexion.conectar();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) {
                Vehiculo v = new Vehiculo();
                v.setPlaca(rs.getString("placa"));
                v.setModelo(rs.getString("modelo"));
                v.setTipoMotor(rs.getString("tipo_motor"));
                v.setCliente(rs.getString("cliente"));
                v.setEstado(rs.getString("estado"));
                lista.add(v);
            }
        } catch (SQLException e) {
            System.err.println("Error al listar: " + e.getMessage());
        }
        return lista;
    }

    // 3. ACTUALIZAR ESTADO
    public void actualizarEstadoVehiculo(int id, String nuevoEstado) {
        String sql = "UPDATE vehiculos SET estado = ? WHERE id = ?";
        try (Connection con = Conexion.conectar();
             PreparedStatement pst = con.prepareStatement(sql)) {
            pst.setString(1, nuevoEstado);
            pst.setInt(2, id);
            pst.executeUpdate();
        } catch (SQLException e) {
            System.err.println("Error al actualizar estado: " + e.getMessage());
        }
    }

    // 4. ELIMINAR
    public void eliminarVehiculo(int id) {
        String sql = "DELETE FROM vehiculos WHERE id = ?";
        try (Connection con = Conexion.conectar();
             PreparedStatement pst = con.prepareStatement(sql)) {
            pst.setInt(1, id);
            pst.executeUpdate();
        } catch (SQLException e) {
            System.err.println("Error al eliminar: " + e.getMessage());
        }
    }
}
