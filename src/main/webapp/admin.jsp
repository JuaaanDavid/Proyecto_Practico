<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.finanzas.datos.conexion" %>
<%
    String rolActual = (String) session.getAttribute("rolUsuario");
    if(rolActual == null || (!rolActual.equals("administrador") && !rolActual.equals("admin"))) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Panel - Cerdito Digital</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="estilos/estilos.css">
</head>
<body>
    <header>
        <div class="d-flex align-items-center justify-content-between mb-4">
            <div style="flex: 1; text-align: left;">
                <img src="imagenes/logo.png" alt="Cerdito Digital" style="max-height: 100px;">
            </div>
            <div style="flex: 2; text-align: center;">
                <h1 class="titulo-header titulo-sombra-blanca m-0">Centro de Control</h1>
            </div>
            <div style="flex: 1;"></div>
        </div>
        <nav>
            <div class="nav-izq"></div>
            <div class="nav-centro">
                <a href="index.jsp" class="btn btn-blanco">Ver Pagina</a>
            </div>
            <div class="nav-der">
                <div class="grupo-botones-nav">
                    <a href="salida.jsp" class="btn btn-dorado">Cerrar Sesión</a>
                </div>
            </div>
        </nav>
    </header>
    <main class="container mt-4 mb-5">
        <div class="d-flex justify-content-between mb-4 bg-light p-3 rounded border">
            <div><a href="nuevo_usuario.jsp" class="btn btn-success fw-bold">Ingresar Nuevo Usuario</a></div>
            <div><a href="bitacora.jsp" class="btn btn-secondary fw-bold">Ver Bitácora del Sistema</a></div>
        </div>
        <div class="tarjeta-categoria borde-oscuro">
            <div class="table-responsive">
                <table class="table table-hover table-bordered text-center align-middle">
                    <thead class="table-dark">
                        <tr>
                            <th>Nombre</th>
                            <th>Correo</th>
                            <th>Rol</th>
                            <th>Estado de Acceso</th>
                            <th>Info Reto Estudiante</th>
                            <th>Acciones</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            conexion miConexion = new conexion();
                            Connection conn = null;
                            try {
                                conn = miConexion.getConexion();
                                PreparedStatement ps = conn.prepareStatement("SELECT nombre, apellido, correo, rol, estado, estado_reto, puntaje FROM usuarios ORDER BY rol ASC, nombre ASC");
                                ResultSet rs = ps.executeQuery();
                                while(rs.next()) {
                                    String nombre = rs.getString("nombre") + " " + rs.getString("apellido");
                                    String correo = rs.getString("correo");
                                    String rolDB = rs.getString("rol").toLowerCase().trim();
                                    String estadoDB = rs.getString("estado"); 
                                    String retoDB = rs.getString("estado_reto");
                                    int puntajeDB = rs.getInt("puntaje"); 
                                    if(estadoDB == null || estadoDB.isEmpty()) estadoDB = "Activo";
                                    if(retoDB == null || retoDB.isEmpty()) retoDB = "Sin enviar";
                                    boolean isAdmin = (rolDB.equals("administrador") || rolDB.equals("admin"));
                                    boolean isBloqueado = estadoDB.equalsIgnoreCase("Bloqueado");
                        %>
                        <tr>
                            <td class="texto-500"><%= nombre %></td>
                            <td><%= correo %></td>
                            <td>
                                <% if(isAdmin) { %><span class="badge bg-danger">Administrador</span><% } else { %><span class="badge bg-success">Estudiante</span><% } %>
                            </td>
                            <td>
                                <% if(isBloqueado) { %><span class="badge bg-danger">Bloqueado</span><% } else { %><span class="badge bg-primary">Activo</span><% } %>
                            </td>
                            <td>
                                <% if(isAdmin) { %> - <% } 
                                   else if(retoDB.equals("Sin enviar")) { %>
                                        <span class="text-muted">Aún no lo envía</span>
                                <% } else if(retoDB.equals("En revisión")) { %>
                                        <span class="badge bg-warning text-dark">En Revisión</span>
                                        <br><small class="texto-verde-bold">Puntaje: <%= puntajeDB %> ⭐</small>
                                <% } else if(retoDB.equals("Aprobado")) { %>
                                        <span class="badge bg-success">¡Aprobado!</span>
                                        <br><small class="fw-bold text-secondary">Puntaje final: <%= puntajeDB %> ⭐</small>
                                <% } %>
                            </td>
                            <td>
                                <a href="actualizar.jsp?usuario=<%= correo %>" class="btn btn-sm btn-outline-primary mb-1">Actualizar</a>
                                <% if(!isAdmin) { %>
                                    <% if(isBloqueado) { %>
                                        <a href="bloquear.jsp?usuario=<%= correo %>&accion=desbloquear" class="btn btn-sm btn-outline-success mb-1">Desbloquear</a>
                                    <% } else { %>
                                        <a href="bloquear.jsp?usuario=<%= correo %>&accion=bloquear" class="btn btn-sm btn-outline-danger mb-1">Bloquear</a>
                                    <% } %>
                                    <% if(retoDB.equals("En revisión")) { %>
                                        <a href="aprobar_reto.jsp?usuario=<%= correo %>" class="btn btn-sm btn-success mb-1">Aprobar Reto</a>
                                    <% } %>
                                <% } %>
                            </td>
                        </tr>
                        <% } 
                            } catch(Exception e) { out.println("<tr><td colspan='6'>Error: " + e.getMessage() + "</td></tr>"); } 
                            finally { if(conn != null) try { conn.close(); } catch(Exception e) {} }
                        %>
                    </tbody>
                </table>
            </div>
        </div>
    </main>
    <footer>
        <p>&copy; 2026 Cerdito Digital</p>
    </footer>
</body>
</html>