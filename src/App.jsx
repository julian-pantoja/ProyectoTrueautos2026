import React, { useState } from "react";
import OrdenServicioForm from "./components/OrdenServicioForm";

const TECNICOS_DISPONIBLES = [
  { label: "Carlos Mendoza - Especialista HV/HEV", value: "Carlos Mendoza" },
  { label: "Laura Ríos - Diagnóstico Electrónico", value: "Laura Ríos" },
  { label: "Diego Ortiz - Mecánica y Tren Motriz", value: "Diego Ortiz" },
];

const ORDENES_INICIALES = [
  {
    id: 1,
    numeroOrden: "ORD-1001",
    placa: "JKL456",
    trenMotriz: "HEV",
    tecnico: "Carlos Mendoza",
    estado: "En diagnóstico",
  },
  {
    id: 2,
    numeroOrden: "ORD-1002",
    placa: "MNO789",
    trenMotriz: "BEV",
    tecnico: "Laura Ríos",
    estado: "En reparación",
  },
  {
    id: 3,
    numeroOrden: "ORD-1003",
    placa: "PQR321",
    trenMotriz: "PHEV",
    tecnico: "Diego Ortiz",
    estado: "En recepción",
  },
];

/**
 * Componente principal del módulo de Órdenes de Servicio y Vehículos HEV/PHEV/BEV
 * para TRUEAUTOS. Integra formulario reutilizable, tabla CRUD, modal y notificación.
 */
export default function App() {
  const [ordenes, setOrdenes] = useState(ORDENES_INICIALES);
  const [ordenEnEdicion, setOrdenEnEdicion] = useState(null);
  const [guardando, setGuardando] = useState(false);
  const [ordenAEliminar, setOrdenAEliminar] = useState(null);
  const [filtroBusqueda, setFiltroBusqueda] = useState("");
  const [aviso, setAviso] = useState(null);

  const mostrarAviso = (titulo, detalle) => {
    setAviso({ titulo, detalle });
    setTimeout(() => {
      setAviso(null);
    }, 3500);
  };

  const ordenesFiltradas = ordenes.filter((item) => {
    const termino = filtroBusqueda.toLowerCase();
    return (
      item.numeroOrden.toLowerCase().includes(termino) ||
      item.placa.toLowerCase().includes(termino) ||
      (item.tecnico && item.tecnico.toLowerCase().includes(termino)) ||
      item.estado.toLowerCase().includes(termino)
    );
  });

  const manejarGuardarOrden = (datosOrden) => {
    setGuardando(true);

    setTimeout(() => {
      if (ordenEnEdicion) {
        setOrdenes((prev) =>
          prev.map((item) =>
            item.id === ordenEnEdicion.id
              ? { ...item, ...datosOrden }
              : item
          )
        );
        mostrarAviso(
          "Orden actualizada",
          `Orden ${ordenEnEdicion.numeroOrden} actualizada correctamente.`
        );
        setOrdenEnEdicion(null);
      } else {
        const siguienteNumero = `ORD-${1000 + ordenes.length + 1}`;
        const nuevaOrden = {
          id: Date.now(),
          numeroOrden: siguienteNumero,
          ...datosOrden,
        };
        setOrdenes((prev) => [nuevaOrden, ...prev]);
        mostrarAviso(
          "Orden guardada",
          `Orden ${siguienteNumero} registrada correctamente.`
        );
      }

      setGuardando(false);
    }, 400);
  };

  const confirmarAnulacionOrden = () => {
    if (!ordenAEliminar) return;

    const codigo = ordenAEliminar.numeroOrden;
    setOrdenes((prev) => prev.filter((item) => item.id !== ordenAEliminar.id));
    setOrdenAEliminar(null);
    mostrarAviso("Orden anulada", `Orden ${codigo} anulada y eliminada de la lista.`);
  };

  return (
    <main style={{ maxWidth: "1000px", margin: "0 auto", padding: "1.5rem", fontFamily: "sans-serif" }}>
      {aviso && (
        <div
          style={{
            position: "fixed",
            top: "1rem",
            right: "1rem",
            backgroundColor: "#1b5e20",
            color: "#fff",
            padding: "0.85rem 1.1rem",
            borderRadius: "6px",
            zIndex: 1100,
            boxShadow: "0 4px 12px rgba(0,0,0,0.2)",
          }}
        >
          <strong>{aviso.titulo}:</strong> {aviso.detalle}
        </div>
      )}

      <header style={{ marginBottom: "1.5rem" }}>
        <h1 style={{ margin: 0 }}>TRUEAUTOS — Órdenes de Servicio (HEV / PHEV / BEV)</h1>
        <p style={{ marginTop: "0.4rem", color: "#555" }}>
          Módulo front-end fortalecido con validación de datos y componentes reutilizables.
        </p>
      </header>

      <section style={{ marginBottom: "2rem", padding: "1.25rem", border: "1px solid #ddd", borderRadius: "8px" }}>
        <h2 style={{ marginTop: 0, marginBottom: "1rem" }}>
          {ordenEnEdicion
            ? `Editar Orden (${ordenEnEdicion.numeroOrden})`
            : "Registrar Nueva Orden de Servicio"}
        </h2>

        <OrdenServicioForm
          ordenInicial={ordenEnEdicion}
          tecnicos={TECNICOS_DISPONIBLES}
          guardando={guardando}
          onGuardar={manejarGuardarOrden}
          onCancelar={ordenEnEdicion ? () => setOrdenEnEdicion(null) : null}
        />
      </section>

      <section style={{ padding: "1.25rem", border: "1px solid #ddd", borderRadius: "8px" }}>
        <div style={{ display: "flex", justifyContent: "space-between", alignItems: "center", marginBottom: "1rem", gap: "1rem", flexWrap: "wrap" }}>
          <h2 style={{ margin: 0 }}>Órdenes Registradas ({ordenesFiltradas.length})</h2>
          <input
            type="text"
            value={filtroBusqueda}
            onChange={(e) => setFiltroBusqueda(e.target.value)}
            placeholder="Buscar por orden, placa, técnico o estado..."
            style={{ padding: "0.5rem", border: "1px solid #ccc", borderRadius: "4px", minWidth: "260px" }}
          />
        </div>

        <div style={{ overflowX: "auto" }}>
          <table style={{ width: "100%", borderCollapse: "collapse", textAlign: "left" }}>
            <thead>
              <tr style={{ borderBottom: "2px solid #ddd", backgroundColor: "#f8f9fa" }}>
                <th style={{ padding: "0.75rem" }}>N° Orden</th>
                <th style={{ padding: "0.75rem" }}>Placa</th>
                <th style={{ padding: "0.75rem" }}>Tren Motriz</th>
                <th style={{ padding: "0.75rem" }}>Técnico</th>
                <th style={{ padding: "0.75rem" }}>Estado</th>
                <th style={{ padding: "0.75rem" }}>Acciones</th>
              </tr>
            </thead>
            <tbody>
              {ordenesFiltradas.length === 0 ? (
                <tr>
                  <td colSpan="6" style={{ padding: "1rem", textAlign: "center", color: "#666" }}>
                    No hay órdenes registradas.
                  </td>
                </tr>
              ) : (
                ordenesFiltradas.map((fila) => (
                  <tr key={fila.id} style={{ borderBottom: "1px solid #eee" }}>
                    <td style={{ padding: "0.75rem", fontWeight: "bold" }}>{fila.numeroOrden}</td>
                    <td style={{ padding: "0.75rem" }}>{fila.placa}</td>
                    <td style={{ padding: "0.75rem" }}>{fila.trenMotriz}</td>
                    <td style={{ padding: "0.75rem" }}>{fila.tecnico || "Sin asignar"}</td>
                    <td style={{ padding: "0.75rem" }}>{fila.estado}</td>
                    <td style={{ padding: "0.75rem" }}>
                      <div style={{ display: "flex", gap: "0.5rem" }}>
                        <button
                          type="button"
                          onClick={() => setOrdenEnEdicion(fila)}
                          style={{ padding: "0.35rem 0.65rem", cursor: "pointer" }}
                        >
                          Editar
                        </button>
                        <button
                          type="button"
                          onClick={() => setOrdenAEliminar(fila)}
                          style={{
                            padding: "0.35rem 0.65rem",
                            backgroundColor: "#c62828",
                            color: "#fff",
                            border: "none",
                            borderRadius: "4px",
                            cursor: "pointer",
                          }}
                        >
                          Eliminar
                        </button>
                      </div>
                    </td>
                  </tr>
                ))
              )}
            </tbody>
          </table>
        </div>
      </section>

      {ordenAEliminar && (
        <div
          style={{
            position: "fixed",
            inset: 0,
            backgroundColor: "rgba(0,0,0,0.45)",
            display: "flex",
            alignItems: "center",
            justifyContent: "center",
            zIndex: 1000,
          }}
        >
          <div style={{ backgroundColor: "#fff", padding: "1.5rem", borderRadius: "8px", maxWidth: "400px", width: "90%" }}>
            <h3 style={{ marginTop: 0 }}>Confirmar anulación</h3>
            <p>
              ¿Seguro que deseas anular y eliminar la orden{" "}
              <strong>{ordenAEliminar.numeroOrden}</strong>?
            </p>
            <div style={{ display: "flex", justifyContent: "flex-end", gap: "0.5rem", marginTop: "1.25rem" }}>
              <button
                type="button"
                onClick={() => setOrdenAEliminar(null)}
                style={{ padding: "0.45rem 0.85rem", cursor: "pointer" }}
              >
                No, conservar
              </button>
              <button
                type="button"
                onClick={confirmarAnulacionOrden}
                style={{
                  padding: "0.45rem 0.85rem",
                  backgroundColor: "#c62828",
                  color: "#fff",
                  border: "none",
                  borderRadius: "4px",
                  cursor: "pointer",
                }}
              >
                Sí, anular
              </button>
            </div>
          </div>
        </div>
      )}
    </main>
  );
}
