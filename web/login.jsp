<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>TRUEAUTOS - Inicio de Sesión</title>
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
        h2 { margin: 0 0 4px 0; color: #16324f; }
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
        .fila-extra {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-top: 10px;
            font-size: 12.5px;
        }
        .fila-extra a { color: #16324f; text-decoration: none; font-weight: bold; }
        .fila-extra a:hover { text-decoration: underline; }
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
    <h2>TRUEAUTOS</h2>
    <div class="sub">Soluciones Digitales — Inicio de Sesión</div>

    <% String error = (String) request.getAttribute("error"); %>
    <% String mensaje = (String) request.getAttribute("mensaje"); %>
    <% if (error != null) { %>
        <div class="msg-error"><%= error %></div>
    <% } %>
    <% if (mensaje != null) { %>
        <div class="msg-ok"><%= mensaje %></div>
    <% } %>

    <form id="formLogin" action="LoginServlet" method="post" novalidate>
        <label for="usuario">Usuario o correo electrónico</label>
        <input type="text" id="usuario" name="usuario" maxlength="100" required placeholder="jpantoja o admin@trueautos.com">

        <label for="password">Contraseña</label>
        <input type="password" id="password" name="password" minlength="6" maxlength="50" required placeholder="Mínimo 6 caracteres">

        <div class="fila-extra">
            <label style="margin:0; font-weight:normal; display:flex; align-items:center; gap:5px;">
                <input type="checkbox" id="mostrarClave" style="width:auto; margin:0;" onclick="toggleClave()"> Ver clave
            </label>
            <a href="recuperarPassword.jsp">¿Olvidaste tu contraseña?</a>
        </div>

        <button type="submit">Ingresar</button>
    </form>
</div>

<script>
function toggleClave() {
    const campo = document.getElementById("password");
    campo.type = campo.type === "password" ? "text" : "password";
}

document.getElementById("formLogin").addEventListener("submit", function (e) {
    const usuario = document.getElementById("usuario").value.trim();
    const password = document.getElementById("password").value;

    if (!usuario || !password) {
        alert("Validación: Debes completar usuario/correo y contraseña.");
        e.preventDefault();
        return;
    }
    if (usuario.length < 3 || usuario.length > 100) {
        alert("Validación: El usuario o correo debe tener entre 3 y 100 caracteres.");
        e.preventDefault();
        return;
    }
    if (/[<>\"';(){}]/.test(usuario)) {
        alert("Validación: Se detectaron caracteres especiales no permitidos en el usuario/correo.");
        e.preventDefault();
        return;
    }
    if (password.length < 6 || password.length > 50) {
        alert("Validación: La contraseña debe tener entre 6 y 50 caracteres.");
        e.preventDefault();
    }
});
</script>
</body>
</html>
