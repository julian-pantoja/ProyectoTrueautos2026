/**
 * Valida los campos obligatorios y formatos básicos de una orden de servicio
 * para el módulo de recepción y gestión de vehículos HEV/PHEV/BEV en TRUEAUTOS.
 * @param {Object} datos - Valores actuales del formulario controlado.
 * @returns {Object} Diccionario de errores por campo (vacío si todo es válido).
 */
export function validarFormularioOrden(datos) {
  const errores = {};

  // Validar placa alfanumérica sin espacios vacíos
  if (!datos.placa || !datos.placa.trim()) {
    errores.placa = "La placa del vehículo es obligatoria.";
  } else if (datos.placa.trim().length < 5) {
    errores.placa = "Ingresa una placa válida (mínimo 5 caracteres).";
  }

  // Validar tipo de tren motriz seleccionado
  if (!datos.trenMotriz) {
    errores.trenMotriz = "Selecciona el tipo de tren motriz (HEV, PHEV o BEV).";
  }

  // Validar formato de correo si el usuario ingresó alguno
  if (datos.correo && !/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(datos.correo.trim())) {
    errores.correo = "Ingresa un correo electrónico válido.";
  }

  // Validar usuario y contraseña para trazabilidad operativa
  if (!datos.usuario || !datos.usuario.trim()) {
    errores.usuario = "El usuario del sistema es obligatorio.";
  }

  if (!datos.contrasena || datos.contrasena.length < 4) {
    errores.contrasena = "Ingresa una contraseña válida (mínimo 4 caracteres).";
  }

  return errores;
}

