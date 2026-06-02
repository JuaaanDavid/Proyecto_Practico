<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.finanzas.datos.conexion" %>
<%
    String rolActual = (String) session.getAttribute("rolUsuario");
    String correoAdmin = (String) session.getAttribute("usuarioLogueado");
    if(rolActual == null || (!rolActual.equals("administrador") && !rolActual.equals("admin"))) {
        response.sendRedirect("login.jsp");
        return;
    }
    String correoEdicion = request.getParameter("usuario");
    if(correoEdicion == null) {
        response.sendRedirect("admin.jsp");
        return;
    }
    String mensaje = "";
    String nombreActual = "", apellidoActual = "", rolEdit = "";
    conexion miConexion = new conexion();
    Connection conn = null;
    if("POST".equalsIgnoreCase(request.getMethod())) {
        String nombre = request.getParameter("txtNombre");
        String apellido = request.getParameter("txtApellido");
        String rol = request.getParameter("cbxRol");
        PreparedStatement psUpd = null;
        PreparedStatement psBitacora = null;
        try {
            conn = miConexion.getConexion();
            psUpd = conn.prepareStatement("UPDATE usuarios SET nombre = ?, apellido = ?, rol = ? WHERE correo = ?");
            psUpd.setString(1, nombre);
            psUpd.setString(2, apellido);
            psUpd.setString(3, rol);
            psUpd.setString(4, correoEdicion);
            psUpd.executeUpdate();
            String detalleBitacora = "Actualizó los datos del usuario: " + correoEdicion;
            psBitacora = conn.prepareStatement("INSERT INTO bitacora (id_usuario, accion) SELECT id_usuario, ? FROM usuarios WHERE correo = ?");
            psBitacora.setString(1, detalleBitacora);
            psBitacora.setString(2, correoAdmin);
            psBitacora.executeUpdate();
            response.sendRedirect("admin.jsp");
            return;
        } catch(Exception e) {
            mensaje = "<div class='alert alert-danger'>Error al actualizar: " + e.getMessage() + "</div>";
        } finally {
            if(psBitacora != null) try { psBitacora.close(); } catch(Exception e) {}
            if(psUpd != null) try { psUpd.close(); } catch(Exception e) {}
        }
    }
    PreparedStatement psSel = null;
    ResultSet rs = null;
    try {
        if(conn == null || conn.isClosed()) conn = miConexion.getConexion();
        psSel = conn.prepareStatement("SELECT nombre, apellido, rol FROM usuarios WHERE correo = ?");
        psSel.setString(1, correoEdicion);
        rs = psSel.executeQuery();
        if(rs.next()) {
            nombreActual = rs.getString("nombre");
            apellidoActual = rs.getString("apellido");
            rolEdit = rs.getString("rol").toLowerCase().trim();
        } else {
            response.sendRedirect("admin.jsp");
            return;
        }
    } catch(Exception e) {
        mensaje = "<div class='alert alert-danger'>Error al buscar datos: " + e.getMessage() + "</div>";
    } finally {
        if(rs != null) try { rs.close(); } catch(Exception e) {}
        if(psSel != null) try { psSel.close(); } catch(Exception e) {}
        if(conn != null) try { conn.close(); } catch(Exception e) {}
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Actualizar Usuario - Cerdito Digital</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="estilos/estilos.css">
</head>
<body class="bg-claro">
    <header>
        <nav>
            <div class="nav-izq">
                <img src="imagenes/logo.png" alt="Cerdito Digital" style="max-height: 80px;">
            </div>
            <div class="nav-centro">
                <h4 class="titulo-sombra-blanca-small">Gestión de Usuarios</h4>
            </div>
            <div class="nav-der">
                <div class="grupo-botones-nav">
                    <a href="admin.jsp" class="btn btn-blanco">Volver al Panel</a>
                    <a href="salida.jsp" class="btn btn-dorado">Cerrar Sesión</a>
                </div>
            </div>
        </nav>
    </header>

    <div class="container mt-5">
        <div class="row justify-content-center">
            <div class="col-md-6">
                <div class="tarjeta-categoria borde-celeste">
                    <h3 class="text-center mb-4 texto-celeste-bold">Actualizar Usuario</h3>
                    <%= mensaje %>
                    <form method="POST" action="actualizar.jsp?usuario=<%= correoEdicion %>">
                        <div class="mb-3">
                            <label class="form-label">Correo Electrónico</label>
                            <input type="email" class="form-control bg-readonly" value="<%= correoEdicion %>" readonly>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Nombre</label>
                            <input type="text" name="txtNombre" class="form-control" value="<%= nombreActual %>" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Apellido</label>
                            <input type="text" name="txtApellido" class="form-control" value="<%= apellidoActual %>" required>
                        </div>
                        <div class="mb-4">
                            <label class="form-label">Rol en el sistema</label>
                            <select name="cbxRol" class="form-select" required>
                                <option value="estudiante" <%= rolEdit.equals("estudiante") ? "selected" : "" %>>Estudiante</option>
                                <option value="administrador" <%= (rolEdit.equals("administrador") || rolEdit.equals("admin")) ? "selected" : "" %>>Administrador</option>
                            </select>
                        </div>
                        <div class="d-flex justify-content-between">
                            <a href="admin.jsp" class="btn btn-blanco">Cancelar y Volver</a>
                            <button type="submit" class="btn btn-dorado btn-dorado-celeste">Actualizar Datos</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
    <footer>
        <p>&copy; 2026 Cerdito Digital</p>
    </footer>
</body>
</html>