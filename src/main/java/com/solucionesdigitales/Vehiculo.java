package com.solucionesdigitales.trueautos;

import jakarta.persistence.*;

@Entity
@Table(name = "vehiculos")
public class Vehiculo {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false, unique = true, length = 15)
    private String placa;

    @Column(nullable = false, length = 100)
    private String modelo;

    @Column(name = "tipo_motor", nullable = false, length = 50)
    private String tipoMotor;

    @Column(nullable = false, length = 120)
    private String cliente;

    @Column(nullable = false, length = 50)
    private String estado;

    public Vehiculo() {
    }

    public Vehiculo(String placa, String modelo, String tipoMotor, String cliente, String estado) {
        this.placa = placa;
        this.modelo = modelo;
        this.tipoMotor = tipoMotor;
        this.cliente = cliente;
        this.estado = estado;
    }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getPlaca() {
        return placa;
    }

    public void setPlaca(String placa) {
        this.placa = placa;
    }

    public String getModelo() {
        return modelo;
    }

    public void setModelo(String modelo) {
        this.modelo = modelo;
    }

    public String getTipoMotor() {
        return tipoMotor;
    }

    public void setTipoMotor(String tipoMotor) {
        this.tipoMotor = tipoMotor;
    }

    public String getCliente() {
        return cliente;
    }

    public void setCliente(String cliente) {
        this.cliente = cliente;
    }

    public String getEstado() {
        return estado;
    }

    public void setEstado(String estado) {
        this.estado = estado;
    }
}
