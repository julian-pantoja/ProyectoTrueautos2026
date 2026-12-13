-- Script de Base de Datos - Proyecto TRUEAUTOS (Soluciones Digitales)
CREATE DATABASE IF NOT EXISTS trueautos_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE trueautos_db;

-- Tabla de Vehículos (Híbridos y Eléctricos)
CREATE TABLE IF NOT EXISTS vehiculos (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    placa VARCHAR(15) NOT NULL UNIQUE,
    modelo VARCHAR(100) NOT NULL,
    tipo_motor VARCHAR(50) NOT NULL,
    cliente VARCHAR(120) NOT NULL,
    estado VARCHAR(50) NOT NULL
);

-- Tabla de Órdenes de Servicio
CREATE TABLE IF NOT EXISTS ordenes_servicio (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    numero_orden VARCHAR(30) NOT NULL UNIQUE,
    placa_vehiculo VARCHAR(15) NOT NULL,
    descripcion_servicio TEXT NOT NULL,
    tecnico_asignado VARCHAR(100) NOT NULL,
    estado_orden VARCHAR(50) NOT NULL,
    fecha_ingreso DATE NOT NULL,
    costo_estimado DECIMAL(12, 2) DEFAULT 0.00,
    CONSTRAINT fk_orden_vehiculo FOREIGN KEY (placa_vehiculo) REFERENCES vehiculos(placa)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

-- Datos iniciales de prueba
INSERT INTO vehiculos (placa, modelo, tipo_motor, cliente, estado) VALUES
('KLM452', 'Toyota Corolla Cross Hybrid', 'Híbrido (HEV)', 'Carlos Mendoza', 'En Taller'),
('NQR890', 'Nissan Qashqai e-POWER', 'Híbrido en Serie', 'Laura Gómez', 'Diagnóstico'),
('BYD102', 'BYD Yuan Plus EV', '100% Eléctrico', 'Andrés Felipe Ruiz', 'Listo para Entrega');

INSERT INTO ordenes_servicio (numero_orden, placa_vehiculo, descripcion_servicio, tecnico_asignado, estado_orden, fecha_ingreso, costo_estimado) VALUES
('OS-2026-001', 'KLM452', 'Mantenimiento preventivo sistema híbrido e inversor', 'Julián Pantoja', 'En Proceso', '2026-11-28', 480000.00),
('OS-2026-002', 'NQR890', 'Escaneo de batería de alto voltaje y frenos regenerativos', 'Julián Pantoja', 'Pendiente', '2026-11-29', 320000.00),
('OS-2026-003', 'BYD102', 'Revisión módulo de carga y actualización de software', 'Camilo Torres', 'Completada', '2026-11-27', 250000.00);
