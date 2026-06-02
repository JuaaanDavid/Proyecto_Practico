<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.finanzas.datos.conexion" %>
<%
    String correo = request.getParameter("correo");
    String clave = request.getParameter("clave");
    if (correo != null && clave != null) {
        conexion miConexion = new conexion();
        Connection conn = null;
        PreparedStatement ps = null;
        PreparedStatement psBitacora = null;
        ResultSet rs = null;
        try {
            conn = miConexion.getConexion();
            ps = conn.prepareStatement("SELECT rol, estado FROM usuarios WHERE correo = ? AND clave = ?");
            ps.setString(1, correo);
            ps.setString(2, clave);
            rs = ps.executeQuery();
            if(rs.next()) {
                String rol = rs.getString("rol").toLowerCase().trim();
                String estado = rs.getString("estado");
                if(estado != null && estado.equalsIgnoreCase("Bloqueado")) {
                    response.sendRedirect("login.jsp?error=bloqueado");
                    return;
                }
                session.setAttribute("usuarioLogueado", correo);
                session.setAttribute("rolUsuario", rol);
                psBitacora = conn.prepareStatement("INSERT INTO bitacora (id_usuario, accion) SELECT id_usuario, 'Inició sesión en el sistema' FROM usuarios WHERE correo = ?");
                psBitacora.setString(1, correo);
                psBitacora.executeUpdate();
                if(rol.equals("administrador") || rol.equals("admin")) {
                    response.sendRedirect("admin.jsp");
                } else {
                    response.sendRedirect("index.jsp");
                }
            } else {
                response.sendRedirect("login.jsp?error=credenciales");
            }
        } catch(Exception e) {
            out.println("Error de Base de Datos: " + e.getMessage());
        } finally {
            if(rs != null) try { rs.close(); } catch(Exception e) {}
            if(ps != null) try { ps.close(); } catch(Exception e) {}
            if(psBitacora != null) try { psBitacora.close(); } catch(Exception e) {}
            if(conn != null) try { conn.close(); } catch(Exception e) {}
        }
    } else {
        response.sendRedirect("login.jsp");
    }
%>