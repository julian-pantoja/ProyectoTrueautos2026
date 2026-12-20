<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String nombreUsuario = (String) session.getAttribute("usuarioNombre");
    String rolUsuario = (String) session.getAttribute("usuarioRol");
    if (nombreUsuario == null || nombreUsuario.trim().isEmpty()) {
        nombreUsuario = "Julián Pantoja";
    }
    if (rolUsuario == null || rolUsuario.trim().isEmpty()) {
        rolUsuario = "Administrador";
    }

    String iniciales = "JP";
    String[] partes = nombreUsuario.trim().split("\\s+");
    if (partes.length >= 2) {
        iniciales = ("" + partes[0].charAt(0) + partes[1].charAt(0)).toUpperCase();
    } else if (partes.length == 1 && partes[0].length() >= 2) {
        iniciales = partes[0].substring(0, 2).toUpperCase();
    }

    String fechaCorte = request.getParameter("fechaCorte");
    if (fechaCorte == null || fechaCorte.trim().isEmpty()) {
        fechaCorte = "2026-08-01";
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>TRUEAUTOS - Módulo de Control de Inventario y Repuestos</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body {
            font-family: "Segoe UI", Arial, sans-serif;
            background-color: #f3f5f8;
            color: #1e293b;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }

        /* Barra superior */
        .topbar {
            background-color: #0056b3;
            color: #ffffff;
            height: 54px;
            padding: 0 36px;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }
        .brand {
            display: flex;
            align-items: center;
            gap: 10px;
            font-weight: 800;
            letter-spacing: 0.5px;
            font-size: 18px;
        }
        .badge-erp {
            background-color: #16a34a;
            color: #ffffff;
            font-size: 10px;
            font-weight: 700;
            padding: 3px 7px;
            border-radius: 4px;
            letter-spacing: 0.4px;
        }
        .user-info {
            display: flex;
            align-items: center;
            gap: 10px;
            font-size: 13px;
        }
        .avatar {
            width: 30px;
            height: 30px;
            border-radius: 50%;
            background-color: #ffffff;
            color: #0056b3;
            font-weight: 700;
            font-size: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        /* Navegación secundaria */
        .subnav {
            background-color: #ffffff;
            border-bottom: 1px solid #e2e8f0;
            padding: 0 36px;
            display: flex;
            gap: 24px;
        }
        .subnav a {
            text-decoration: none;
            color: #475569;
            font-size: 13px;
            font-weight: 500;
            padding: 12px 2px;
            border-bottom: 2px solid transparent;
            transition: color 0.15s, border-color 0.15s;
        }
        .subnav a:hover {
            color: #0056b3;
        }
        .subnav a.active {
            color: #0056b3;
            font-weight: 700;
            border-bottom-color: #0056b3;
        }

        /* Contenido principal */
        .main-content {
            flex: 1;
            padding: 28px 36px;
            max-width: 1380px;
            width: 100%;
            margin: 0 auto;
        }
        .header-row {
            display: flex;
            align-items: flex-start;
            justify-content: space-between;
            gap: 16px;
            margin-bottom: 20px;
            flex-wrap: wrap;
        }
        .page-title {
            font-size: 20px;
            font-weight: 700;
            color: #0f172a;
            margin-bottom: 4px;
        }
        .page-subtitle {
            font-size: 13px;
            color: #64748b;
        }
        .badge-sap {
            background-color: #dcfce7;
            color: #15803d;
            border: 1px solid #86efac;
            font-size: 11px;
            font-weight: 600;
            padding: 5px 12px;
            border-radius: 999px;
            white-space: nowrap;
        }

        /* Tarjeta contenedora */
        .panel-card {
            background-color: #ffffff;
            border-radius: 10px;
            padding: 22px 24px;
            box-shadow: 0 2px 10px rgba(15, 23, 42, 0.06);
        }
        .card-toolbar {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 14px;
            margin-bottom: 18px;
            flex-wrap: wrap;
        }
        .card-title {
            font-size: 15px;
            font-weight: 700;
            color: #0f172a;
        }
        .filter-form {
            display: flex;
            align-items: center;
            gap: 10px;
            flex-wrap: wrap;
        }
        .filter-label {
            font-size: 12px;
            color: #475569;
            font-weight: 500;
        }
        .date-input {
            padding: 6px 10px;
            border: 1px solid #cbd5e1;
            border-radius: 6px;
            font-size: 12.5px;
            color: #1e293b;
            background-color: #ffffff;
        }
        .btn-filtrar {
            background-color: #1d4ed8;
            color: #ffffff;
            border: none;
            border-radius: 6px;
            padding: 7px 14px;
            font-size: 12.5px;
            font-weight: 600;
            cursor: pointer;
            transition: background-color 0.15s;
        }
        .btn-filtrar:hover {
            background-color: #1e40af;
        }
        .filtro-aviso {
            font-size: 12px;
            color: #475569;
            margin-bottom: 12px;
            display: none;
        }

        /* Tabla */
        .table-wrap {
            width: 100%;
            overflow-x: auto;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            font-size: 12.5px;
        }
        thead th {
            background-color: #091326;
            color: #ffffff;
            text-align: left;
            padding: 11px 14px;
            font-size: 10.5px;
            font-weight: 700;
            letter-spacing: 0.5px;
            text-transform: uppercase;
        }
        thead th:first-child {
            border-top-left-radius: 6px;
        }
        thead th:last-child {
            border-top-right-radius: 6px;
        }
        tbody td {
            padding: 13px 14px;
            border-bottom: 1px solid #e2e8f0;
            color: #334155;
            vertical-align: middle;
        }
        tbody tr:last-child td {
            border-bottom: none;
        }
        .sku-link {
            color: #2563eb;
            font-weight: 600;
            text-decoration: none;
        }
        .sku-link:hover {
            text-decoration: underline;
        }
        .stock-ok {
            font-weight: 700;
            color: #0f172a;
        }
        .stock-critico {
            font-weight: 700;
            color: #dc2626;
        }
        .estado-pill {
            display: inline-block;
            font-size: 11px;
            font-weight: 600;
            padding: 3px 10px;
            border-radius: 999px;
        }
        .estado-optimo {
            background-color: #dcfce7;
            color: #15803d;
        }
        .estado-critico {
            background-color: #fee2e2;
            color: #dc2626;
        }

        /* Pie de página */
        .footer {
            text-align: center;
            padding: 14px 20px;
            font-size: 11px;
            color: #64748b;
            background-color: #f3f5f8;
        }
    </style>
</head>
<body>

    <header class="topbar">
        <div class="brand">
            <span>TRUEAUTOS</span>
            <span class="badge-erp">ERP / CRM</span>
        </div>
        <div class="user-info">
            <span><%= nombreUsuario %> (<%= rolUsuario %>)</span>
            <div class="avatar"><%= iniciales %></div>
        </div>
    </header>

    <nav class="subnav">
        <a href="dashboard.jsp">Inicio</a>
        <a href="login.jsp">Recepción</a>
        <a href="ordenesServicio.jsp">Órdenes</a>
        <a href="listarVehiculos.jsp">Taller</a>
        <a href="almacenSap.jsp" class="active">Almacén / SAP</a>
    </nav>

    <main class="main-content">
        <div class="header-row">
            <div>
                <h1 class="page-title">Módulo de Control de Inventario y Repuestos</h1>
                <p class="page-subtitle">Trazabilidad de componentes y auditoría de stock conectada con SAP.</p>
            </div>
            <span class="badge-sap">Estado SAP: Sincronizado</span>
        </div>

        <section class="panel-card">
            <div class="card-toolbar">
                <h2 class="card-title">Módulo de Control de Inventario y Consulta Histórica (ERP/SAP)</h2>
                <form class="filter-form" id="formFiltroCierre" onsubmit="filtrarPorCorte(event)">
                    <label class="filter-label" for="fechaCorte">Corte:</label>
                    <input class="date-input" type="date" id="fechaCorte" name="fechaCorte" value="<%= fechaCorte %>">
                    <button type="submit" class="btn-filtrar">Filtrar Cierre</button>
                </form>
            </div>

            <div class="filtro-aviso" id="avisoCorte"></div>

            <div class="table-wrap">
                <table>
                    <thead>
                        <tr>
                            <th>CÓDIGO / SKU</th>
                            <th>DESCRIPCIÓN REPUESTO</th>
                            <th>UBICACIÓN BODEGA</th>
                            <th>STOCK ACTUAL</th>
                            <th>CIERRE HISTÓRICO</th>
                            <th>ESTADO</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td><a href="#" class="sku-link" onclick="verDetalleSku('SKU-FLT-001'); return false;">SKU-FLT-001</a></td>
                            <td>Filtro Aceite Sintético Toyota 1.8</td>
                            <td>Pasillo B - Estante 3</td>
                            <td><span class="stock-ok">14 Unid.</span></td>
                            <td>22 Unid.</td>
                            <td><span class="estado-pill estado-optimo">Óptimo</span></td>
                        </tr>
                        <tr>
                            <td><a href="#" class="sku-link" onclick="verDetalleSku('SKU-PST-088'); return false;">SKU-PST-088</a></td>
                            <td>Pastillas Freno Delanteras Ceramic</td>
                            <td>Pasillo A - Estante 1</td>
                            <td><span class="stock-critico">2 Unid.</span></td>
                            <td>8 Unid.</td>
                            <td><span class="estado-pill estado-critico">Crítico / Reorden</span></td>
                        </tr>
                        <tr>
                            <td><a href="#" class="sku-link" onclick="verDetalleSku('SKU-BAT-400'); return false;">SKU-BAT-400</a></td>
                            <td>Módulo de Celdas Batería Alta Tensión (Hybrid)</td>
                            <td>Zona Segura HV - Rack 2</td>
                            <td><span class="stock-ok">5 Unid.</span></td>
                            <td>4 Unid.</td>
                            <td><span class="estado-pill estado-optimo">Óptimo</span></td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </section>
    </main>

    <footer class="footer">
        TRUEAUTOS ERP/CRM © 2026 - Desarrollado por Soluciones Digitales
    </footer>

    <script>
        function filtrarPorCorte(event) {
            event.preventDefault();
            const valor = document.getElementById("fechaCorte").value;
            const aviso = document.getElementById("avisoCorte");
            if (!valor) {
                aviso.style.display = "block";
                aviso.textContent = "Selecciona una fecha de corte válida para consultar el cierre histórico.";
                return;
            }
            const partes = valor.split("-");
            const formatoLegible = partes.length === 3 ? partes[2] + "/" + partes[1] + "/" + partes[0] : valor;
            aviso.style.display = "block";
            aviso.textContent = "Mostrando consulta histórica de cierre con fecha de corte: " + formatoLegible + " (ERP/SAP).";
        }

        function verDetalleSku(sku) {
            alert("Repuesto: " + sku + "\nSincronización activa con SAP (MM-IM).");
        }
    </script>

</body>
</html>
