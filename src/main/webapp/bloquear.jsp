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
    String correoObjetivo = request.getParameter("usuario");
    String accion = request.getParameter("accion");
    if(correoObjetivo != null && accion != null) {
        String nuevoEstado = accion.equals("bloquear") ? "Bloqueado" : "Activo";
        String detalleAccion = accion.equals("bloquear") ? "Bloqueó al usuario: " + correoObjetivo : "Desbloqueó al usuario: " + correoObjetivo;
        conexion miConexion = new conexion();
        Connection conn = null;
        PreparedStatement psUpdate = null;
        PreparedStatement psBitacora = null;
        try {
            conn = miConexion.getConexion();
            String sqlUpdate = "UPDATE usuarios SET estado = ? WHERE correo = ?";
            psUpdate = conn.prepareStatement(sqlUpdate);
            psUpdate.setString(1, nuevoEstado);
            psUpdate.setString(2, correoObjetivo);
            psUpdate.executeUpdate();
            String sqlBitacora = "INSERT INTO bitacora (id_usuario, accion) SELECT id_usuario, ? FROM usuarios WHERE correo = ?";
            psBitacora = conn.prepareStatement(sqlBitacora);
            psBitacora.setString(1, detalleAccion);
            psBitacora.setString(2, correoAdmin);
            psBitacora.executeUpdate();
        } catch(Exception e) {
            System.out.println("Error: " + e.getMessage());
        } finally {
            if(psUpdate != null) try { psUpdate.close(); } catch(Exception e) {}
            if(psBitacora != null) try { psBitacora.close(); } catch(Exception e) {}
            if(conn != null) try { conn.close(); } catch(Exception e) {}
        }
    }
    response.sendRedirect("admin.jsp");
%>