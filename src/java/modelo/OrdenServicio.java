package modelo;

import java.time.LocalDate;

/**
 * Representa una orden de servicio en TRUEAUTOS (propuesta por Soluciones Digitales)
 * para el diagnóstico, mantenimiento o reparación de vehículos híbridos y eléctricos.
 */
public class OrdenServicio {
// Atributos de la orden de servicio asociados al registro en base de datos
    private int idOrden;
    private String placaVehiculo;
    private String tipoVehiculo;
    private String descripcionFalla;
    private String estado;
    private LocalDate fechaIngreso;
// Constructores vacío y parametrizado para instanciar la orden
    public OrdenServicio() {
    }

    public OrdenServicio(int idOrden, String placaVehiculo, String tipoVehiculo,
                         String descripcionFalla, String estado, LocalDate fechaIngreso) {
        this.idOrden = idOrden;
        this.placaVehiculo = placaVehiculo;
        this.tipoVehiculo = tipoVehiculo;
        this.descripcionFalla = descripcionFalla;
        this.estado = estado;
        this.fechaIngreso = fechaIngreso;
    }

    public int getIdOrden() {
        return idOrden;
    }

    public void setIdOrden(int idOrden) {
        this.idOrden = idOrden;
    }

    public String getPlacaVehiculo() {
        return placaVehiculo;
    }

    public void setPlacaVehiculo(String placaVehiculo) {
        this.placaVehiculo = placaVehiculo;
    }

    public String getTipoVehiculo() {
        return tipoVehiculo;
    }

    public void setTipoVehiculo(String tipoVehiculo) {
        this.tipoVehiculo = tipoVehiculo;
    }

    public String getDescripcionFalla() {
        return descripcionFalla;
    }

    public void setDescripcionFalla(String descripcionFalla) {
        this.descripcionFalla = descripcionFalla;
    }

    public String getEstado() {
        return estado;
    }

    public void setEstado(String estado) {
        this.estado = estado;
    }

    public LocalDate getFechaIngreso() {
        return fechaIngreso;
    }

    public void setFechaIngreso(LocalDate fechaIngreso) {
        this.fechaIngreso = fechaIngreso;
    }
}
