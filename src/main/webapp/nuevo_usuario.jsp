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
    String mensaje = "";
    if("POST".equalsIgnoreCase(request.getMethod())) {
        String nombre = request.getParameter("txtNombre");
        String apellido = request.getParameter("txtApellido");
        String correo = request.getParameter("txtCorreo");
        String clave = request.getParameter("txtClave");
        String rol = request.getParameter("cbxRol");
        conexion miConexion = new conexion();
        Connection conn = null;
        PreparedStatement psCheck = null;
        PreparedStatement psInsert = null;
        PreparedStatement psBitacora = null;
        ResultSet rs = null;
        try {
            conn = miConexion.getConexion();
            psCheck = conn.prepareStatement("SELECT correo FROM usuarios WHERE correo = ?");
            psCheck.setString(1, correo);
            rs = psCheck.executeQuery();
            if(rs.next()) {
                mensaje = "<div class='alert alert-danger'>El correo " + correo + " ya está registrado.</div>";
            } else {
                psInsert = conn.prepareStatement("INSERT INTO usuarios (nombre, apellido, correo, clave, rol, estado) VALUES (?, ?, ?, ?, ?, 'Activo')");
                psInsert.setString(1, nombre);
                psInsert.setString(2, apellido);
                psInsert.setString(3, correo);
                psInsert.setString(4, clave);
                psInsert.setString(5, rol);
                psInsert.executeUpdate();
                String detalleBitacora = "Creó un nuevo usuario en el sistema: " + correo;
                psBitacora = conn.prepareStatement("INSERT INTO bitacora (id_usuario, accion) SELECT id_usuario, ? FROM usuarios WHERE correo = ?");
                psBitacora.setString(1, detalleBitacora);
                psBitacora.setString(2, correoAdmin);
                psBitacora.executeUpdate();
                response.sendRedirect("admin.jsp");
                return;
            }
        } catch(Exception e) {
            mensaje = "<div class='alert alert-danger'>Error de Base de Datos: " + e.getMessage() + "</div>";
        } finally {
            if(rs != null) try { rs.close(); } catch(Exception e) {}
            if(psCheck != null) try { psCheck.close(); } catch(Exception e) {}
            if(psInsert != null) try { psInsert.close(); } catch(Exception e) {}
            if(psBitacora != null) try { psBitacora.close(); } catch(Exception e) {}
            if(conn != null) try { conn.close(); } catch(Exception e) {}
        }
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Nuevo Usuario - Cerdito Digital</title>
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
    <main class="container mt-5 mb-5">
        <div class="row justify-content-center">
            <div class="col-md-6">
                <div class="tarjeta-categoria borde-verde">
                    <h3 class="text-center mb-4 texto-verde-bold">Ingresar Nuevo Usuario</h3>
                    <%= mensaje %>
                    <form method="POST" action="nuevo_usuario.jsp">
                        <div class="mb-3">
                            <label class="form-label">Nombre</label>
                            <input type="text" name="txtNombre" class="form-control" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Apellido</label>
                            <input type="text" name="txtApellido" class="form-control" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Correo Electrónico</label>
                            <input type="email" name="txtCorreo" class="form-control" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Contraseña (Mínimo 8 caracteres)</label>
                            <input type="password" name="txtClave" class="form-control" minlength="8" required>
                        </div>
                        <div class="mb-4">
                            <label class="form-label">Rol en el sistema</label>
                            <select name="cbxRol" class="form-select" required>
                                <option value="estudiante">Estudiante</option>
                                <option value="administrador">Administrador</option>
                            </select>
                        </div>
                        <div class="d-flex justify-content-between">
                            <a href="admin.jsp" class="btn btn-blanco">Cancelar y Volver</a>
                            <button type="submit" class="btn btn-success">Guardar Usuario</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </main>
    <footer>
        <p>&copy; 2026 Cerdito Digital</p>
    </footer>
</body>
</html>