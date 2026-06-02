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
    <title>Bitácora del Sistema - Cerdito Digital</title>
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
                <h4 class="titulo-sombra-blanca-small">Auditoría del Sistema</h4>
            </div>
            <div class="nav-der">
                <div class="grupo-botones-nav">
                    <a href="admin.jsp" class="btn btn-blanco btn-blanco-morado">Volver al Panel</a>
                    <a href="salida.jsp" class="btn btn-dorado">Cerrar Sesión</a>
                </div>
            </div>
        </nav>
    </header>
    <main class="container mt-5 mb-5">
        <div class="tarjeta-categoria borde-gris">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h3 class="texto-gris-bold-m0">Registro de Movimientos (Bitácora)</h3>
                <span class="badge bg-dark">Solo lectura</span>
            </div>
            <p class="text-muted mb-4">Aquí se registran las acciones importantes realizadas por los administradores y usuarios dentro de la plataforma.</p>
            <div class="table-responsive">
                <table class="table table-hover table-striped table-bordered align-middle">
                    <thead class="table-dark text-center">
                        <tr>
                            <th class="w-20">Fecha y Hora</th>
                            <th class="w-20">Usuario (Correo e ID)</th>
                            <th class="w-60">Acción Realizada</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            conexion miConexion = new conexion();
                            Connection conn = null;
                            PreparedStatement ps = null;
                            ResultSet rs = null;
                            try {
                                conn = miConexion.getConexion();
                                String sql = "SELECT b.id_usuario, u.correo, b.accion, TO_CHAR(b.fecha_hora, 'DD/MM/YYYY HH24:MI:SS') as fecha_formateada FROM bitacora b LEFT JOIN usuarios u ON b.id_usuario = u.id_usuario ORDER BY b.fecha_hora DESC";
                                ps = conn.prepareStatement(sql);
                                rs = ps.executeQuery();
                                boolean hayRegistros = false;
                                while(rs.next()) {
                                    hayRegistros = true;
                                    String fecha = rs.getString("fecha_formateada");
                                    String idUsuario = rs.getString("id_usuario");
                                    String correoUsuario = rs.getString("correo");
                                    String detalleAccion = rs.getString("accion");
                                    
                                    if(correoUsuario == null || correoUsuario.isEmpty()) {
                                        correoUsuario = "Usuario Eliminado";
                                    }
                        %>
                        <tr>
                            <td class="text-center fw-bold text-secondary"><%= fecha %></td>
                            <td class="text-center"><%= correoUsuario %> <small class="text-muted">(ID: <%= idUsuario %>)</small></td>
                            <td><%= detalleAccion %></td>
                        </tr>
                        <%
                                }
                                if(!hayRegistros) {
                                    out.println("<tr><td colspan='3' class='text-center text-muted py-4'>No hay registros en la bitácora todavía.</td></tr>");
                                }
                            } catch(Exception e) {
                                out.println("<tr><td colspan='3' class='text-danger text-center'><strong>Error al leer la bitácora:</strong> " + e.getMessage() + "</td></tr>");
                            } finally {
                                if(rs != null) try { rs.close(); } catch(Exception e) {}
                                if(ps != null) try { ps.close(); } catch(Exception e) {}
                                if(conn != null) try { conn.close(); } catch(Exception e) {}
                            }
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