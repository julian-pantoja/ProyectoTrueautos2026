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
    <title>TRUEAUTOS - Panel de Control del Taller</title>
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
            padding: 30px 36px;
            max-width: 1380px;
            width: 100%;
            margin: 0 auto;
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
            margin-bottom: 24px;
        }

        /* Grid de tarjetas */
        .kpi-grid {
            display: grid;
            grid-template-columns: repeat(4, minmax(220px, 1fr));
            gap: 20px;
        }
        @media (max-width: 1024px) {
            .kpi-grid { grid-template-columns: repeat(2, 1fr); }
        }
        @media (max-width: 600px) {
            .kpi-grid { grid-template-columns: 1fr; }
        }

        .kpi-card {
            background-color: #ffffff;
            border-radius: 8px;
            padding: 20px 22px;
            box-shadow: 0 2px 8px rgba(15, 23, 42, 0.06);
            border-left: 4px solid #0056b3;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            min-height: 136px;
        }
        .kpi-card.azul { border-left-color: #0056b3; }
        .kpi-card.amarillo { border-left-color: #eab308; }
        .kpi-card.verde { border-left-color: #16a34a; }
        .kpi-card.rojo { border-left-color: #ef4444; }

        .kpi-category {
            font-size: 10px;
            font-weight: 700;
            letter-spacing: 0.6px;
            color: #64748b;
            text-transform: uppercase;
            margin-bottom: 6px;
        }
        .kpi-name {
            font-size: 14px;
            font-weight: 600;
            color: #1e293b;
        }
        .kpi-bottom {
            margin-top: 22px;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }
        .kpi-number {
            font-size: 28px;
            font-weight: 800;
            color: #0f172a;
            line-height: 1;
        }
        .pill {
            font-size: 11px;
            font-weight: 600;
            padding: 4px 10px;
            border-radius: 999px;
        }
        .pill-verde { background-color: #dcfce7; color: #15803d; }
        .pill-amarillo { background-color: #fef9c3; color: #a16207; }
        .pill-rojo { background-color: #fee2e2; color: #b91c1c; }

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
    <button type="button" class="user-trigger" onclick="abrirModalPerfil()" title="Editar información personal">
        <span id="headerUserLabel"><%= nombreUsuario %> (<%= rolUsuario %>)</span>
        <span class="user-trigger-hint">Editar</span>
        <div class="avatar" id="headerUserAvatar"><%= iniciales %></div>
    </button>
</div>
    </header>

    <nav class="subnav">
        <a href="dashboard.jsp" class="active">Inicio</a>
        <a href="recepcion.jsp">Recepción</a>
        <a href="ordenesServicio.jsp">Órdenes</a>
        <a href="listarVehiculos.jsp">Taller</a>
        <a href="almacenSap.jsp">Almacén / SAP</a>
    </nav>

    <main class="main-content">
        <h1 class="page-title">Panel de Control del Taller</h1>
        <p class="page-subtitle">Resumen operativo de vehículos híbridos, eléctricos y gestión de repuestos.</p>

        <section class="kpi-grid">
            <article class="kpi-card azul">
                <div>
                    <div class="kpi-category">ESTADO ACTUAL</div>
                    <div class="kpi-name">Autos en Taller</div>
                </div>
                <div class="kpi-bottom">
                    <span class="kpi-number">18</span>
                    <span class="pill pill-verde">+3 hoy</span>
                </div>
            </article>

            <article class="kpi-card amarillo">
                <div>
                    <div class="kpi-category">PROCESO TÉCNICO</div>
                    <div class="kpi-name">En Diagnóstico</div>
                </div>
                <div class="kpi-bottom">
                    <span class="kpi-number">5</span>
                    <span class="pill pill-amarillo">Pendientes</span>
                </div>
            </article>

            <article class="kpi-card verde">
                <div>
                    <div class="kpi-category">CONTROL DE CALIDAD</div>
                    <div class="kpi-name">Listos para Entrega</div>
                </div>
                <div class="kpi-bottom">
                    <span class="kpi-number">7</span>
                    <span class="pill pill-verde">Finalizados</span>
                </div>
            </article>

            <article class="kpi-card rojo">
                <div>
                    <div class="kpi-category">LOGÍSTICA / SAP</div>
                    <div class="kpi-name">Alerta Stock Repuestos</div>
                </div>
                <div class="kpi-bottom">
                    <span class="kpi-number">4</span>
                    <span class="pill pill-rojo">Crítico</span>
                </div>
            </article>
        </section>
    </main>

    <footer class="footer">
        TRUEAUTOS ERP/CRM © 2026 - Desarrollado por Soluciones Digitales
    </footer>
<jsp:include page="perfilUsuarioModal.jsp" />

</body>
</html>
