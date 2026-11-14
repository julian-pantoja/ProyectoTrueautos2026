<%@page import="java.util.List"%>
<%@page import="modelo.Vehiculo"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>TRUEAUTOS - Listado de Vehículos</title>
    </head>
    <body>
        <h1>Inventario Actual - Soluciones Digitales (TRUEAUTOS)</h1>
        
        <table border="1" cellpadding="10">
            <thead>
                <tr>
                    <th>Placa</th>
                    <th>Modelo</th>
                    <th>Tipo de Motor</th>
                    <th>Cliente</th>
                    <th>Estado</th>
                </tr>
            </thead>
            <tbody>
                <%
                    List<Vehiculo> lista = (List<Vehiculo>) request.getAttribute("vehiculos");
                    if (lista != null && !lista.isEmpty()) {
                        for (Vehiculo v : lista) {
                %>
                <tr>
                    <td><%= v.getPlaca() %></td>
                    <td><%= v.getModelo() %></td>
                    <td><%= v.getTipoMotor() %></td>
                    <td><%= v.getCliente() %></td>
                    <td><%= v.getEstado() %></td>
                </tr>
                <% 
                        }
                    } else { 
                %>
                <tr>
                    <td colspan="5" align="center">No hay vehículos registrados en el sistema.</td>
                </tr>
                <% } %>
            </tbody>
        </table>
        
        <br>
        <a href="index.html">Registrar un nuevo vehículo</a>
    </body>
</html>
