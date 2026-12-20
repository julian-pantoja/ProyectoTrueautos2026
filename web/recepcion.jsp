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
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>TRUEAUTOS - P-02 Formulario de Recepción e Inspección Vehicular</title>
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

        /* Barra de navegación secundaria */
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
            max-width: 1120px;
            width: 100%;
            margin: 0 auto;
        }
        .page-header {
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
            margin-bottom: 3px;
        }
        .page-subtitle {
            font-size: 12.5px;
            color: #64748b;
        }
        .badge-orden {
            background-color: #dbeafe;
            color: #1d4ed8;
            font-size: 11.5px;
            font-weight: 700;
            padding: 5px 12px;
            border-radius: 999px;
            white-space: nowrap;
        }

        /* Tarjeta principal del formulario */
        .form-card {
            background-color: #ffffff;
            border-radius: 10px;
            padding: 26px 30px;
            box-shadow: 0 2px 10px rgba(15, 23, 42, 0.06);
        }
        .section-title {
            font-size: 14px;
            font-weight: 700;
            color: #0f172a;
            padding-bottom: 10px;
            border-bottom: 1px solid #e2e8f0;
            margin-bottom: 18px;
        }
        .section-title:not(:first-child) {
            margin-top: 26px;
        }

        .grid-2 {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 16px 22px;
        }
        @media (max-width: 720px) {
            .grid-2 { grid-template-columns: 1fr; }
        }

        .field-group {
            display: flex;
            flex-direction: column;
        }
        .field-label {
            font-size: 10.5px;
            font-weight: 700;
            letter-spacing: 0.4px;
            color: #475569;
            text-transform: uppercase;
            margin-bottom: 6px;
        }
        .form-input {
            width: 100%;
            padding: 9px 12px;
            border: 1px solid #cbd5e1;
            border-radius: 6px;
            font-size: 13px;
            color: #0f172a;
            background-color: #ffffff;
            transition: border-color 0.15s;
        }
        .form-input:focus {
            outline: none;
            border-color: #0056b3;
        }
        .placa-input {
            font-weight: 700;
        }

        /* Rango / Medidores */
        .range-wrapper {
            padding-top: 4px;
        }
        input[type="range"].slider-bar {
            -webkit-appearance: none;
            appearance: none;
            width: 100%;
            height: 6px;
            border-radius: 999px;
            outline: none;
            cursor: pointer;
            margin: 6px 0 8px 0;
        }
        input[type="range"].slider-bar::-webkit-slider-thumb {
            -webkit-appearance: none;
            appearance: none;
            width: 14px;
            height: 14px;
            border-radius: 50%;
            background: #ffffff;
            border: 2px solid #0056b3;
            box-shadow: 0 1px 3px rgba(0, 0, 0, 0.25);
            cursor: pointer;
        }
        .range-meta {
            font-size: 11px;
            font-weight: 600;
        }
        .meta-combustible { color: #2563eb; }
        .meta-bateria { color: #16a34a; }

        /* Textarea observaciones */
        .form-textarea {
            width: 100%;
            min-height: 78px;
            padding: 10px 12px;
            border: 1px solid #cbd5e1;
            border-radius: 6px;
            font-family: "Segoe UI", Arial, sans-serif;
            font-size: 13px;
            color: #1e293b;
            resize: vertical;
        }
        .form-textarea:focus {
            outline: none;
            border-color: #0056b3;
        }

        /* Acciones */
        .form-actions {
            margin-top: 24px;
            padding-top: 18px;
            border-top: 1px solid #e2e8f0;
            display: flex;
            justify-content: flex-end;
            gap: 10px;
        }
        .btn-cancelar {
            background-color: #64748b;
            color: #ffffff;
            border: none;
            border-radius: 6px;
            padding: 9px 16px;
            font-size: 12.5px;
            font-weight: 600;
            cursor: pointer;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
        }
        .btn-cancelar:hover { background-color: #475569; }
        .btn-guardar {
            background-color: #15803d;
            color: #ffffff;
            border: none;
            border-radius: 6px;
            padding: 9px 18px;
            font-size: 12.5px;
            font-weight: 600;
            cursor: pointer;
        }
        .btn-guardar:hover { background-color: #166534; }

        .alerta-ok {
            background-color: #dcfce7;
            color: #15803d;
            border: 1px solid #86efac;
            padding: 10px 14px;
            border-radius: 6px;
            font-size: 12.5px;
            margin-bottom: 18px;
            display: none;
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
        <a href="recepcion.jsp" class="active">Recepción</a>
        <a href="ordenesServicio.jsp">Órdenes</a>
        <a href="listarVehiculos.jsp">Taller</a>
        <a href="almacenSap.jsp">Almacén / SAP</a>
    </nav>

    <main class="main-content">
        <div class="page-header">
            <div>
                <h1 class="page-title">P-02 Formulario de Recepción e Inspección Vehicular</h1>
                <p class="page-subtitle">Registro inicial del vehículo e inspección para ingreso a taller.</p>
            </div>
            <span class="badge-orden">Nº Orden: OR-2026-089</span>
        </div>

        <section class="form-card">
            <div class="alerta-ok" id="mensajeRecepcion"></div>

            <form id="formRecepcion" onsubmit="guardarRecepcion(event)">
                <h2 class="section-title">1. Datos del Vehículo y Cliente</h2>
                <div class="grid-2">
                    <div class="field-group">
                        <label class="field-label" for="placa">PLACA DEL VEHÍCULO:</label>
                        <input type="text" id="placa" name="placa" class="form-input placa-input" value="KLE-849" required>
                    </div>
                    <div class="field-group">
                        <label class="field-label" for="propietario">PROPIETARIO / CLIENTE:</label>
                        <input type="text" id="propietario" name="propietario" class="form-input" value="Julián Andrés Pantoja Montenegro" required>
                    </div>
                    <div class="field-group">
                        <label class="field-label" for="modelo">MODELO / TECNOLOGÍA:</label>
                        <input type="text" id="modelo" name="modelo" class="form-input" value="Toyota Corolla Cross Hybrid 2024" required>
                    </div>
                    <div class="field-group">
                        <label class="field-label" for="kilometraje">KILOMETRAJE:</label>
                        <input type="number" id="kilometraje" name="kilometraje" class="form-input" value="34500" min="0" required>
                    </div>
                </div>

                <h2 class="section-title">2. Estado de Carga y Combustible</h2>
                <div class="grid-2">
                    <div class="field-group range-wrapper">
                        <label class="field-label" for="nivelCombustible">NIVEL DE COMBUSTIBLE:</label>
                        <input type="range" id="nivelCombustible" name="nivelCombustible" class="slider-bar" min="0" max="100" value="75" oninput="actualizarCombustible()">
                        <span class="range-meta meta-combustible" id="textoCombustible">75% (3/4 Tanque)</span>
                    </div>

                    <div class="field-group range-wrapper">
                        <label class="field-label" for="bateriaHv">BATERÍA DE ALTA TENSIÓN (HV SOC):</label>
                        <input type="range" id="bateriaHv" name="bateriaHv" class="slider-bar" min="0" max="100" value="82" oninput="actualizarBateria()">
                        <span class="range-meta meta-bateria" id="textoBateria">82% (Carga Segura)</span>
                    </div>
                </div>

                <h2 class="section-title">3. Motivo de Ingreso y Observaciones</h2>
                <div class="field-group">
                    <textarea id="observaciones" name="observaciones" class="form-textarea">Revision periódica de sistema híbrido e inspección del paquete de baterías HV.</textarea>
                </div>

                <div class="form-actions">
                    <a href="dashboard.jsp" class="btn-cancelar">Cancelar</a>
                    <button type="submit" class="btn-guardar">Generar Orden de Ingreso</button>
                </div>
            </form>
        </section>
    </main>

    <footer class="footer">
        TRUEAUTOS ERP/CRM © 2026 - Desarrollado por Soluciones Digitales
    </footer>

    <script>
        function actualizarCombustible() {
            const slider = document.getElementById("nivelCombustible");
            const val = parseInt(slider.value, 10);
            slider.style.background = "linear-gradient(to right, #2563eb 0%, #2563eb " + val + "%, #e2e8f0 " + val + "%, #e2e8f0 100%)";

            let fraccion = "Vacío";
            if (val >= 88) fraccion = "Tanque Lleno";
            else if (val >= 63) fraccion = "3/4 Tanque";
            else if (val >= 38) fraccion = "1/2 Tanque";
            else if (val >= 13) fraccion = "1/4 Tanque";
            else if (val > 0) fraccion = "Reserva";

            document.getElementById("textoCombustible").textContent = val + "% (" + fraccion + ")";
        }

        function actualizarBateria() {
            const slider = document.getElementById("bateriaHv");
            const val = parseInt(slider.value, 10);
            slider.style.background = "linear-gradient(to right, #16a34a 0%, #16a34a " + val + "%, #e2e8f0 " + val + "%, #e2e8f0 100%)";

            let estado = "Carga Segura";
            if (val < 20) estado = "Carga Crítica";
            else if (val < 40) estado = "Carga Baja";

            document.getElementById("textoBateria").textContent = val + "% (" + estado + ")";
        }

        function guardarRecepcion(event) {
            event.preventDefault();
            const placa = document.getElementById("placa").value.trim();
            const cliente = document.getElementById("propietario").value.trim();
            const aviso = document.getElementById("mensajeRecepcion");
            aviso.style.display = "block";
            aviso.textContent = "Orden OR-2026-089 registrada en interfaz para el vehículo " + placa + " (" + cliente + ").";
        }

        actualizarCombustible();
        actualizarBateria();
    </script>

</body>
</html>
