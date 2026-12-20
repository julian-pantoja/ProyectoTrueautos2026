<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="modelo.OrdenServicio"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>TRUEAUTOS - Órdenes de Servicio</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 24px; background-color: #f4f6f9; }
        .contenedor { max-width: 920px; margin: auto; background: #fff; padding: 20px; border-radius: 8px; }
        h1, h2 { color: #1f2937; }
        .campo { margin-bottom: 12px; }
        label { display: block; font-weight: bold; margin-bottom: 4px; }
        input, select, textarea { width: 100%; padding: 8px; border: 1px solid #cbd5e1; border-radius: 4px; box-sizing: border-box; }
        button { background-color: #0f766e; color: #fff; padding: 10px 16px; border: none; border-radius: 4px; cursor: pointer; }
        button:hover { background-color: #115e59; }
        .error { color: #b91c1c; background: #fee2e2; padding: 10px; border-radius: 4px; margin-bottom: 12px; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { border: 1px solid #e2e8f0; padding: 10px; text-align: left; }
        th { background-color: #e2e8f0; }
    </style>
</head>
<body>
<div class="contenedor">
    <h1>TRUEAUTOS — Módulo de Órdenes de Servicio</h1>
    <p>Soluciones Digitales — Registro y consulta de órdenes para vehículos híbridos y eléctricos.</p>

    <%
        String error = (String) request.getAttribute("mensajeError");
        if (error != null) {
    %>
        <div class="error"><%= error %></div>
    <%
        }
    %>

    <form action="OrdenServicioServlet" method="post">
        <div class="campo">
            <label for="placaVehiculo">Placa del vehículo:</label>
            <input type="text" id="placaVehiculo" name="placaVehiculo" placeholder="Ej. ABC123" required>
        </div>

        <div class="campo">
            <label for="tipoVehiculo">Tipo de vehículo:</label>
            <select id="tipoVehiculo" name="tipoVehiculo">
                <option value="Hibrido (HEV)">Híbrido (HEV)</option>
                <option value="Hibrido Enchufable (PHEV)">Híbrido Enchufable (PHEV)</option>
                <option value="Electrico (BEV)">Eléctrico (BEV)</option>
                <option value="Microhibrido (MHEV)">Microhíbrido (MHEV)</option>
            </select>
        </div>

        <div class="campo">
            <label for="descripcionFalla">Descripción de falla o diagnóstico solicitado:</label>
            <textarea id="descripcionFalla" name="descripcionFalla" rows="3" placeholder="Ej. Revisión de sistema de carga y diagnóstico de batería..." required></textarea>
        </div>

        <button type="submit">Registrar Orden de Servicio</button>
    </form>

    <h2>Órdenes Registradas</h2>
    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Placa</th>
                <th>Tipo</th>
                <th>Descripción</th>
                <th>Estado</th>
                <th>Fecha Ingreso</th>
            </tr>
        </thead>
        <tbody>
        <%
            List<OrdenServicio> lista = (List<OrdenServicio>) request.getAttribute("listaOrdenes");
            if (lista != null && !lista.isEmpty()) {
                for (OrdenServicio item : lista) {
        %>
            <tr>
                <td><%= item.getIdOrden() %></td>
                <td><%= item.getPlacaVehiculo() %></td>
                <td><%= item.getTipoVehiculo() %></td>
                <td><%= item.getDescripcionFalla() %></td>
                <td><%= item.getEstado() %></td>
                <td><%= item.getFechaIngreso() %></td>
            </tr>
        <%
                }
            } else {
        %>
            <tr>
                <td colspan="6">No hay órdenes de servicio registradas aún.</td>
            </tr>
        <%
            }
        %>
        </tbody>
    </table>
</div>
</body>
</html>
