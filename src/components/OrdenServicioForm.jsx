import React, { useState, useEffect } from "react";
import { validarFormularioOrden } from "../utils/validacionesOrden";

const OPCIONES_TREN_MOTRIZ = [
  { label: "Híbrido Completo (HEV)", value: "HEV" },
  { label: "Híbrido Enchufable (PHEV)", value: "PHEV" },
  { label: "100% Eléctrico (BEV)", value: "BEV" },
];

const OPCIONES_ESTADO = [
  { label: "En recepción", value: "En recepción" },
  { label: "En diagnóstico", value: "En diagnóstico" },
  { label: "En reparación", value: "En reparación" },
  { label: "Finalizado", value: "Finalizado" },
];

/**
 * Componente reutilizable para registrar o editar una orden de servicio en TRUEAUTOS.
 */
export default function OrdenServicioForm({
  ordenInicial = null,
  tecnicos = [],
  guardando = false,
  onGuardar,
  onCancelar,
}) {
  const estadoVacio = {
    placa: "",
    vin: "",
    trenMotriz: "",
    tecnico: "",
    estado: "En recepción",
    propietario: "",
    telefono: "",
    correo: "",
    usuario: "",
    contrasena: "",
  };

  const [formulario, setFormulario] = useState(estadoVacio);
  const [errores, setErrores] = useState({});
  const [mostrarClave, setMostrarClave] = useState(false);

  useEffect(() => {
    if (ordenInicial) {
      setFormulario({ ...estadoVacio, ...ordenInicial });
    } else {
      setFormulario(estadoVacio);
    }
    setErrores({});
    setMostrarClave(false);
  }, [ordenInicial]);

  const manejarCambioCampo = (campo, valor) => {
    setFormulario((prev) => ({ ...prev, [campo]: valor }));
    if (errores[campo]) {
      setErrores((prev) => ({ ...prev, [campo]: null }));
    }
  };

  const manejarEnvioFormulario = (e) => {
    e.preventDefault();
    const erroresDetectados = validarFormularioOrden(formulario);
    setErrores(erroresDetectados);

    if (Object.keys(erroresDetectados).length === 0) {
      onGuardar({
        ...formulario,
        placa: formulario.placa.trim().toUpperCase(),
      });
    }
  };

  return (
    <form onSubmit={manejarEnvioFormulario} style={{ display: "grid", gap: "0.9rem" }}>
      <div>
        <label htmlFor="placa" style={{ display: "block", fontWeight: "bold", marginBottom: "0.25rem" }}>
          Placa del vehículo *
        </label>
        <input
          id="placa"
          type="text"
          value={formulario.placa}
          onChange={(e) => manejarCambioCampo("placa", e.target.value)}
          placeholder="Ej: JKL456"
          style={{ width: "100%", padding: "0.5rem", border: "1px solid #ccc", borderRadius: "4px" }}
        />
        {errores.placa && <small style={{ color: "#c62828" }}>{errores.placa}</small>}
      </div>

      <div>
        <label htmlFor="trenMotriz" style={{ display: "block", fontWeight: "bold", marginBottom: "0.25rem" }}>
          Tipo de tren motriz *
        </label>
        <select
          id="trenMotriz"
          value={formulario.trenMotriz}
          onChange={(e) => manejarCambioCampo("trenMotriz", e.target.value)}
          style={{ width: "100%", padding: "0.5rem", border: "1px solid #ccc", borderRadius: "4px" }}
        >
          <option value="">Selecciona tren motriz</option>
          {OPCIONES_TREN_MOTRIZ.map((op) => (
            <option key={op.value} value={op.value}>
              {op.label}
            </option>
          ))}
        </select>
        {errores.trenMotriz && (
          <small style={{ color: "#c62828" }}>{errores.trenMotriz}</small>
        )}
      </div>

      <div>
        <label htmlFor="tecnico" style={{ display: "block", fontWeight: "bold", marginBottom: "0.25rem" }}>
          Técnico asignado
        </label>
        <select
          id="tecnico"
          value={formulario.tecnico}
          onChange={(e) => manejarCambioCampo("tecnico", e.target.value)}
          style={{ width: "100%", padding: "0.5rem", border: "1px solid #ccc", borderRadius: "4px" }}
        >
          <option value="">Selecciona técnico</option>
          {tecnicos.map((tec) => (
            <option key={tec.value} value={tec.value}>
              {tec.label}
            </option>
          ))}
        </select>
      </div>

      <div>
        <label htmlFor="estado" style={{ display: "block", fontWeight: "bold", marginBottom: "0.25rem" }}>
          Estado de la orden
        </label>
        <select
          id="estado"
          value={formulario.estado}
          onChange={(e) => manejarCambioCampo("estado", e.target.value)}
          style={{ width: "100%", padding: "0.5rem", border: "1px solid #ccc", borderRadius: "4px" }}
        >
          {OPCIONES_ESTADO.map((est) => (
            <option key={est.value} value={est.value}>
              {est.label}
            </option>
          ))}
        </select>
      </div>

      <div>
        <label htmlFor="correo" style={{ display: "block", fontWeight: "bold", marginBottom: "0.25rem" }}>
          Correo electrónico
        </label>
        <input
          id="correo"
          type="text"
          value={formulario.correo}
          onChange={(e) => manejarCambioCampo("correo", e.target.value)}
          placeholder="correo@ejemplo.com"
          style={{ width: "100%", padding: "0.5rem", border: "1px solid #ccc", borderRadius: "4px" }}
        />
        {errores.correo && <small style={{ color: "#c62828" }}>{errores.correo}</small>}
      </div>

      <div>
        <label htmlFor="usuario" style={{ display: "block", fontWeight: "bold", marginBottom: "0.25rem" }}>
          Usuario *
        </label>
        <input
          id="usuario"
          type="text"
          value={formulario.usuario}
          onChange={(e) => manejarCambioCampo("usuario", e.target.value)}
          placeholder="Usuario del sistema"
          style={{ width: "100%", padding: "0.5rem", border: "1px solid #ccc", borderRadius: "4px" }}
        />
        {errores.usuario && <small style={{ color: "#c62828" }}>{errores.usuario}</small>}
      </div>

      <div>
        <label htmlFor="contrasena" style={{ display: "block", fontWeight: "bold", marginBottom: "0.25rem" }}>
          Contraseña *
        </label>
        <div style={{ display: "flex", gap: "0.5rem" }}>
          <input
            id="contrasena"
            type={mostrarClave ? "text" : "password"}
            value={formulario.contrasena}
            onChange={(e) => manejarCambioCampo("contrasena", e.target.value)}
            placeholder="Ingresa tu contraseña"
            style={{ flex: 1, padding: "0.5rem", border: "1px solid #ccc", borderRadius: "4px" }}
          />
          <button
            type="button"
            onClick={() => setMostrarClave((prev) => !prev)}
            style={{ padding: "0.5rem 0.75rem", cursor: "pointer" }}
          >
            {mostrarClave ? "Ocultar" : "Mostrar"}
          </button>
        </div>
        {errores.contrasena && (
          <small style={{ color: "#c62828" }}>{errores.contrasena}</small>
        )}
      </div>

      <div style={{ display: "flex", gap: "0.5rem", justifyContent: "flex-end", marginTop: "0.5rem" }}>
        {onCancelar && (
          <button
            type="button"
            onClick={onCancelar}
            disabled={guardando}
            style={{ padding: "0.55rem 1rem", cursor: "pointer" }}
          >
            Cancelar
          </button>
        )}
        <button
          type="submit"
          disabled={guardando}
          style={{
            padding: "0.55rem 1rem",
            backgroundColor: "#1976d2",
            color: "#fff",
            border: "none",
            borderRadius: "4px",
            cursor: "pointer",
          }}
        >
          {guardando
            ? "Guardando..."
            : ordenInicial
            ? "Actualizar Orden"
            : "Guardar Orden"}
        </button>
      </div>
    </form>
  );
}
