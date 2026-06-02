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
    if(correoObjetivo != null) {
        conexion miConexion = new conexion();
        Connection conn = null;
        try {
            conn = miConexion.getConexion();
            PreparedStatement psUpdate = conn.prepareStatement("UPDATE usuarios SET estado_reto = 'Aprobado' WHERE correo = ?");
            psUpdate.setString(1, correoObjetivo);
            psUpdate.executeUpdate();
            String detalleAccion = "Aprobó el Reto Final del estudiante: " + correoObjetivo;
            PreparedStatement psBit = conn.prepareStatement("INSERT INTO bitacora (id_usuario, accion) SELECT id_usuario, ? FROM usuarios WHERE correo = ?");
            psBit.setString(1, detalleAccion);
            psBit.setString(2, correoAdmin);
            psBit.executeUpdate();
        } catch(Exception e) {
            System.out.println("Error aprobando: " + e.getMessage());
        } finally {
            if(conn != null) try { conn.close(); } catch(Exception e) {}
        }
    }
    response.sendRedirect("admin.jsp");
%>