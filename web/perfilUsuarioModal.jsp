<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String perfilNombre = (String) session.getAttribute("usuarioNombre");
    String perfilRol = (String) session.getAttribute("usuarioRol");
    String perfilCorreo = (String) session.getAttribute("usuarioCorreo");
    String perfilTelefono = (String) session.getAttribute("usuarioTelefono");
    String perfilCiudad = (String) session.getAttribute("usuarioCiudad");
    String perfilDireccion = (String) session.getAttribute("usuarioDireccion");
    String perfilArea = (String) session.getAttribute("usuarioArea");

    if (perfilNombre == null || perfilNombre.trim().isEmpty()) {
        perfilNombre = "Julián Andrés Pantoja Montenegro";
    }
    if (perfilRol == null || perfilRol.trim().isEmpty()) {
        perfilRol = "Administrador";
    }
    if (perfilCorreo == null || perfilCorreo.trim().isEmpty()) {
        perfilCorreo = "jpantoja@trueautos.com";
    }
    if (perfilTelefono == null || perfilTelefono.trim().isEmpty()) {
        perfilTelefono = "+57 300 000 0000";
    }
    if (perfilCiudad == null || perfilCiudad.trim().isEmpty()) {
        perfilCiudad = "Santiago de Cali, Valle del Cauca";
    }
    if (perfilDireccion == null || perfilDireccion.trim().isEmpty()) {
        perfilDireccion = "Antonio Nariño (Comuna 16), Cali";
    }
    if (perfilArea == null || perfilArea.trim().isEmpty()) {
        perfilArea = "Operaciones / ERP & Logística";
    }

    String perfilIniciales = "JP";
    String[] partesPerfil = perfilNombre.trim().split("\\s+");
    if (partesPerfil.length >= 2) {
        perfilIniciales = ("" + partesPerfil[0].charAt(0) + partesPerfil[1].charAt(0)).toUpperCase();
    } else if (partesPerfil.length == 1 && partesPerfil[0].length() >= 2) {
        perfilIniciales = partesPerfil[0].substring(0, 2).toUpperCase();
    }
%>

<style>
    .user-trigger {
        display: inline-flex;
        align-items: center;
        gap: 10px;
        background: transparent;
        border: 1px solid rgba(255, 255, 255, 0.28);
        border-radius: 999px;
        padding: 3px 10px 3px 12px;
        color: #ffffff;
        font-family: inherit;
        font-size: 13px;
        cursor: pointer;
        transition: background-color 0.15s, border-color 0.15s;
    }
    .user-trigger:hover {
        background-color: rgba(255, 255, 255, 0.14);
        border-color: rgba(255, 255, 255, 0.55);
    }
    .user-trigger-hint {
        font-size: 11px;
        opacity: 0.85;
    }

    .perfil-modal-backdrop {
        position: fixed;
        inset: 0;
        background-color: rgba(15, 23, 42, 0.55);
        display: none;
        align-items: center;
        justify-content: center;
        padding: 20px;
        z-index: 9999;
    }
    .perfil-modal-backdrop.open {
        display: flex;
    }
    .perfil-modal {
        position: relative;
        background-color: #ffffff;
        color: #1e293b;
        width: 100%;
        max-width: 580px;
        border-radius: 12px;
        box-shadow: 0 20px 45px rgba(15, 23, 42, 0.25);
        overflow: hidden;
    }
    .perfil-modal-header {
        background-color: #0056b3;
        color: #ffffff;
        padding: 16px 22px;
        display: flex;
        align-items: center;
        justify-content: space-between;
    }
    .perfil-modal-title {
        font-size: 16px;
        font-weight: 700;
    }
    .perfil-modal-sub {
        font-size: 12px;
        opacity: 0.9;
        margin-top: 2px;
    }
    .perfil-close-btn {
        background: rgba(255, 255, 255, 0.16);
        color: #ffffff;
        border: none;
        width: 30px;
        height: 30px;
        border-radius: 50%;
        font-size: 16px;
        cursor: pointer;
        line-height: 1;
    }
    .perfil-close-btn:hover {
        background: rgba(255, 255, 255, 0.28);
    }
    .perfil-modal-body {
        padding: 22px;
    }
    .perfil-grid {
        display: grid;
        grid-template-columns: repeat(2, 1fr);
        gap: 14px 16px;
    }
    @media (max-width: 600px) {
        .perfil-grid { grid-template-columns: 1fr; }
    }
    .perfil-field {
        display: flex;
        flex-direction: column;
    }
    .perfil-field.full-width {
        grid-column: 1 / -1;
    }
    .perfil-label {
        font-size: 11px;
        font-weight: 700;
        text-transform: uppercase;
        letter-spacing: 0.4px;
        color: #475569;
        margin-bottom: 5px;
    }
    .perfil-input {
        padding: 8px 11px;
        border: 1px solid #cbd5e1;
        border-radius: 6px;
        font-size: 13px;
        color: #0f172a;
        font-family: inherit;
    }
    .perfil-input:focus {
        outline: none;
        border-color: #0056b3;
    }
    .perfil-toast {
        background-color: #dcfce7;
        color: #15803d;
        border: 1px solid #86efac;
        padding: 9px 12px;
        border-radius: 6px;
        font-size: 12.5px;
        margin-bottom: 14px;
        display: none;
    }
    .perfil-modal-footer {
        padding: 14px 22px;
        background-color: #f8fafc;
        border-top: 1px solid #e2e8f0;
        display: flex;
        justify-content: flex-end;
        gap: 10px;
    }
    .btn-perfil-cancel {
        background-color: #e2e8f0;
        color: #334155;
        border: none;
        border-radius: 6px;
        padding: 8px 14px;
        font-size: 12.5px;
        font-weight: 600;
        cursor: pointer;
    }
    .btn-perfil-save {
        background-color: #0056b3;
        color: #ffffff;
        border: none;
        border-radius: 6px;
        padding: 8px 16px;
        font-size: 12.5px;
        font-weight: 600;
        cursor: pointer;
    }
    .btn-perfil-save:hover {
        background-color: #004085;
    }

    /* Overlay con motor eléctrico cargando */
    .motor-loader-overlay {
        position: absolute;
        inset: 0;
        background-color: rgba(255, 255, 255, 0.94);
        display: none;
        flex-direction: column;
        align-items: center;
        justify-content: center;
        gap: 12px;
        z-index: 20;
        text-align: center;
        padding: 24px;
    }
    .motor-loader-overlay.active {
        display: flex;
    }
    .motor-rotor-spin {
        transform-origin: 48px 48px;
        animation: girarRotorMotor 1.1s linear infinite;
    }
    .motor-bobina-pulso {
        animation: pulsarBobina 1s ease-in-out infinite alternate;
    }
    @keyframes girarRotorMotor {
        from { transform: rotate(0deg); }
        to { transform: rotate(360deg); }
    }
    @keyframes pulsarBobina {
        from { opacity: 0.55; }
        to { opacity: 1; }
    }
    .motor-loader-title {
        font-size: 14px;
        font-weight: 700;
        color: #0f172a;
    }
    .motor-loader-sub {
        font-size: 12px;
        color: #475569;
    }
</style>

<div class="perfil-modal-backdrop" id="modalPerfilUsuario" onclick="cerrarModalBackdrop(event)">
    <div class="perfil-modal" role="dialog" aria-modal="true" aria-labelledby="tituloModalPerfil">
        <div class="motor-loader-overlay" id="motorCargandoOverlay">
            <svg width="96" height="96" viewBox="0 0 96 96" fill="none" aria-hidden="true">
                <!-- Carcasa y patas del motor eléctrico -->
                <rect x="24" y="26" width="48" height="44" rx="8" fill="#e2e8f0" stroke="#0056b3" stroke-width="3"/>
                <rect x="30" y="70" width="8" height="7" rx="2" fill="#334155"/>
                <rect x="58" y="70" width="8" height="7" rx="2" fill="#334155"/>
                <!-- Caja de bornes superior -->
                <rect x="36" y="16" width="24" height="10" rx="3" fill="#0056b3"/>
                <!-- Bobinas / estator -->
                <line x1="32" y1="34" x2="64" y2="34" stroke="#16a34a" stroke-width="2.5" stroke-linecap="round" class="motor-bobina-pulso"/>
                <line x1="32" y1="62" x2="64" y2="62" stroke="#16a34a" stroke-width="2.5" stroke-linecap="round" class="motor-bobina-pulso"/>
                <!-- Rotor giratorio central con aspas -->
                <g class="motor-rotor-spin">
                    <circle cx="48" cy="48" r="12" fill="#0056b3"/>
                    <circle cx="48" cy="48" r="4.5" fill="#ffffff"/>
                    <line x1="48" y1="36" x2="48" y2="60" stroke="#ffffff" stroke-width="2"/>
                    <line x1="36" y1="48" x2="60" y2="48" stroke="#ffffff" stroke-width="2"/>
                </g>
                <!-- Eje de salida -->
                <rect x="72" y="44" width="12" height="8" rx="2" fill="#475569"/>
            </svg>
            <div class="motor-loader-title" id="textoEstadoMotor">Actualizando información del perfil...</div>
            <div class="motor-loader-sub">Energizando módulo de usuario y cerrando ventana automáticamente</div>
        </div>

        <div class="perfil-modal-header">
            <div>
                <div class="perfil-modal-title" id="tituloModalPerfil">Editar Información Personal</div>
                <div class="perfil-modal-sub">Datos del perfil de usuario en TRUEAUTOS ERP / CRM</div>
            </div>
            <button type="button" class="perfil-close-btn" onclick="cerrarModalPerfil()" aria-label="Cerrar">&times;</button>
        </div>

        <form id="formEditarPerfil" onsubmit="guardarPerfilUsuario(event)">
            <div class="perfil-modal-body">
                <div class="perfil-toast" id="perfilToast"></div>

                <div class="perfil-grid">
                    <div class="perfil-field full-width">
                        <label class="perfil-label" for="inputPerfilNombre">Nombre completo</label>
                        <input type="text" id="inputPerfilNombre" class="perfil-input" value="<%= perfilNombre %>" required>
                    </div>

                    <div class="perfil-field">
                        <label class="perfil-label" for="inputPerfilRol">Rol / Cargo</label>
                        <input type="text" id="inputPerfilRol" class="perfil-input" value="<%= perfilRol %>" required>
                    </div>

                    <div class="perfil-field">
                        <label class="perfil-label" for="inputPerfilTelefono">Teléfono</label>
                        <input type="text" id="inputPerfilTelefono" class="perfil-input" value="<%= perfilTelefono %>">
                    </div>

                    <div class="perfil-field">
                        <label class="perfil-label" for="inputPerfilCorreo">Correo electrónico</label>
                        <input type="email" id="inputPerfilCorreo" class="perfil-input" value="<%= perfilCorreo %>" required>
                    </div>

                    <div class="perfil-field">
                        <label class="perfil-label" for="inputPerfilCiudad">Ciudad</label>
                        <input type="text" id="inputPerfilCiudad" class="perfil-input" value="<%= perfilCiudad %>">
                    </div>

                    <div class="perfil-field full-width">
                        <label class="perfil-label" for="inputPerfilDireccion">Dirección de residencia / Sede</label>
                        <input type="text" id="inputPerfilDireccion" class="perfil-input" value="<%= perfilDireccion %>">
                    </div>

                    <div class="perfil-field full-width">
                        <label class="perfil-label" for="inputPerfilArea">Área / Dependencia</label>
                        <input type="text" id="inputPerfilArea" class="perfil-input" value="<%= perfilArea %>">
                    </div>
                </div>
            </div>

            <div class="perfil-modal-footer">
                <button type="button" class="btn-perfil-cancel" onclick="cerrarModalPerfil()">Cancelar</button>
                <button type="submit" class="btn-perfil-save" id="btnGuardarPerfil">Guardar cambios</button>
            </div>
        </form>
    </div>
</div>

<script>
    let temporizadorCierrePerfil = null;

    function abrirModalPerfil() {
        if (temporizadorCierrePerfil) {
            clearTimeout(temporizadorCierrePerfil);
            temporizadorCierrePerfil = null;
        }
        const overlay = document.getElementById("motorCargandoOverlay");
        if (overlay) overlay.classList.remove("active");

        const toast = document.getElementById("perfilToast");
        if (toast) toast.style.display = "none";

        document.getElementById("modalPerfilUsuario").classList.add("open");
    }

    function cerrarModalPerfil() {
        if (temporizadorCierrePerfil) {
            clearTimeout(temporizadorCierrePerfil);
            temporizadorCierrePerfil = null;
        }
        const overlay = document.getElementById("motorCargandoOverlay");
        if (overlay) overlay.classList.remove("active");

        document.getElementById("modalPerfilUsuario").classList.remove("open");
    }

    function cerrarModalBackdrop(event) {
        if (event.target.id === "modalPerfilUsuario") {
            cerrarModalPerfil();
        }
    }

    function calcularIniciales(nombre) {
        const partes = nombre.trim().split(/\s+/).filter(Boolean);
        if (partes.length >= 2) {
            return (partes[0][0] + partes[1][0]).toUpperCase();
        }
        if (partes.length === 1 && partes[0].length >= 2) {
            return partes[0].slice(0, 2).toUpperCase();
        }
        return "JP";
    }

    function guardarPerfilUsuario(event) {
        event.preventDefault();
        const nombre = document.getElementById("inputPerfilNombre").value.trim();
        const rol = document.getElementById("inputPerfilRol").value.trim();

        const overlay = document.getElementById("motorCargandoOverlay");
        const estadoMotor = document.getElementById("textoEstadoMotor");
        if (estadoMotor) {
            estadoMotor.textContent = "Guardando cambios de " + nombre + "...";
        }
        if (overlay) {
            overlay.classList.add("active");
        }

        temporizadorCierrePerfil = setTimeout(function () {
            const textoHeader = document.getElementById("headerUserLabel");
            const avatarHeader = document.getElementById("headerUserAvatar");

            if (textoHeader) {
                textoHeader.textContent = nombre + " (" + rol + ")";
            }
            if (avatarHeader) {
                avatarHeader.textContent = calcularIniciales(nombre);
            }

            if (overlay) {
                overlay.classList.remove("active");
            }
            document.getElementById("modalPerfilUsuario").classList.remove("open");
        }, 3000);
    }
</script>
