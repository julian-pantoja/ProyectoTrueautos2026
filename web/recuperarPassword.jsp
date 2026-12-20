<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>TRUEAUTOS - Recuperar Contraseña</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #eef2f6;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            margin: 0;
        }
        .card {
            background: #ffffff;
            padding: 28px;
            border-radius: 10px;
            box-shadow: 0 4px 16px rgba(0,0,0,0.12);
            width: 380px;
        }
        h2 { margin: 0 0 6px 0; color: #16324f; }
        .sub { font-size: 13px; color: #5a6872; margin-bottom: 16px; }
        label { display: block; margin-top: 12px; font-size: 13px; font-weight: bold; color: #243447; }
        input {
            width: 100%;
            padding: 9px 10px;
            margin-top: 5px;
            border: 1px solid #c5d0dc;
            border-radius: 6px;
            box-sizing: border-box;
            font-size: 14px;
        }
        button {
            width: 100%;
            margin-top: 18px;
            padding: 10px;
            background-color: #16324f;
            color: #ffffff;
            border: none;
            border-radius: 6px;
            font-size: 14px;
            font-weight: bold;
            cursor: pointer;
        }
        button:hover { background-color: #0e2236; }
        .volver {
            display: block;
            text-align: center;
            margin-top: 14px;
            font-size: 13px;
            color: #16324f;
            text-decoration: none;
            font-weight: bold;
        }
        .volver:hover { text-decoration: underline; }
        .msg-error {
            background-color: #fde8e8;
            color: #9b1c1c;
            border: 1px solid #f8b4b4;
            padding: 10px;
            border-radius: 6px;
            font-size: 13px;
            margin-bottom: 12px;
        }
        .msg-ok {
            background-color: #e6f7ed;
            color: #136f3a;
            border: 1px solid #9ae6b4;
            padding: 10px;
            border-radius: 6px;
            font-size: 13px;
            margin-bottom: 12px;
        }
    </style>
</head>
<body>
<div class="card">
    <h2>Recuperar Contraseña</h2>
    <div class="sub">TRUEAUTOS — Restablece el acceso de tu cuenta</div>

    <% String error = (String) request.getAttribute("error"); %>
    <% String mensaje = (String) request.getAttribute("mensaje"); %>
    <% if (error != null) { %>
        <div class="msg-error"><%= error %></div>
    <% } %>
    <% if (mensaje != null) { %>
        <div class="msg-ok"><%= mensaje %></div>
    <% } %>

    <form id="formRecuperar" action="RecuperarPasswordServlet" method="post" novalidate>
        <label for="correo">Correo electrónico registrado</label>
        <input type="email" id="correo" name="correo" maxlength="100" required placeholder="admin@trueautos.com">

        <label for="nuevaPassword">Nueva contraseña</label>
        <input type="password" id="nuevaPassword" name="nuevaPassword" minlength="6" maxlength="50" required placeholder="Entre 6 y 50 caracteres">

        <label for="confirmarPassword">Confirmar nueva contraseña</label>
        <input type="password" id="confirmarPassword" name="confirmarPassword" minlength="6" maxlength="50" required placeholder="Repite la nueva contraseña">

        <button type="submit">Restablecer contraseña</button>
    </form>

    <a class="volver" href="login.jsp">Volver al inicio de sesión</a>
</div>

<script>
document.getElementById("formRecuperar").addEventListener("submit", function (e) {
    const correo = document.getElementById("correo").value.trim();
    const nueva = document.getElementById("nuevaPassword").value;
    const confirmar = document.getElementById("confirmarPassword").value;
    const regexCorreo = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

    if (!correo || !nueva || !confirmar) {
        alert("Validación: Todos los campos son obligatorios.");
        e.preventDefault();
        return;
    }
    if (!regexCorreo.test(correo) || correo.length > 100) {
        alert("Validación: Ingresa un correo electrónico válido.");
        e.preventDefault();
        return;
    }
    if (nueva.length < 6 || nueva.length > 50) {
        alert("Validación: La nueva contraseña debe tener entre 6 y 50 caracteres.");
        e.preventDefault();
        return;
    }
    if (nueva !== confirmar) {
        alert("Validación: La nueva contraseña y su confirmación no coinciden.");
        e.preventDefault();
    }
});
</script>
</body>
</html>
