<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.finanzas.datos.conexion" %>
<%
    String rolActual = (String) session.getAttribute("rolUsuario");
    String correoEstudiante = (String) session.getAttribute("usuarioLogueado");
    if(correoEstudiante == null || rolActual == null || !rolActual.equals("estudiante")) {
        response.sendRedirect("login.jsp");
        return;
    }
    String puntosObtenidos = request.getParameter("puntajeObtenido");
    if(puntosObtenidos == null) {
        puntosObtenidos = "0"; 
    }
    int puntosGuardar = 0;
    try {
        puntosGuardar = Integer.parseInt(puntosObtenidos);
    } catch(Exception e) {}
    conexion miConexion = new conexion();
    Connection conn = null;
    try {
        conn = miConexion.getConexion();
        PreparedStatement psUpd = conn.prepareStatement("UPDATE usuarios SET estado_reto = 'En revisión', puntaje = ? WHERE correo = ?");
        psUpd.setInt(1, puntosGuardar);
        psUpd.setString(2, correoEstudiante);
        psUpd.executeUpdate();
        psUpd.close();
        PreparedStatement psBit = conn.prepareStatement("INSERT INTO bitacora (id_usuario, accion) SELECT id_usuario, 'Completó el minijuego y envió su reto con puntaje de ' || ? FROM usuarios WHERE correo = ?");
        psBit.setInt(1, puntosGuardar);
        psBit.setString(2, correoEstudiante);
        psBit.executeUpdate();
        psBit.close();
    } catch(Exception e) {
        System.out.println("Error en victoria: " + e.getMessage());
    } finally {
        if(conn != null) try { conn.close(); } catch(Exception e) {}
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>¡Victoria! - Finanzas ODS 4</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="estilos/estilos.css">
</head>
<body class="bg-muy-claro">
    <header>
        <nav>
            <div class="nav-izq"></div>
            <div class="nav-centro"></div>
            <div class="nav-der">
                <div class="grupo-botones-nav">
                    <a href="salida.jsp" class="btn btn-dorado">Cerrar Sesión</a>
                </div>
            </div>
        </nav>
    </header>
    <main class="container text-center mb-5">
        <div class="row justify-content-center">
            <div class="col-md-8 col-lg-6">
                <div class="pantalla-celebracion">
                    <div class="trofeo-gigante">🏆</div>
                    <h1 class="titulo-victoria">¡RETO SUPERADO!</h1>
                    <h4 class="text-muted mb-4">Te has convertido en un Súper Explorador Financiero. Tu puntuación final es:</h4>
                    <div class="texto-puntos mb-4"><%= puntosObtenidos %> ⭐</div>
                    <p class="texto-11rem-gris-m30">
                        Has demostrado que sabes diferenciar entre necesidades y deseos, cómo ahorrar y el poder de la inversión. ¡Sigue así!
                    </p>
                    <div class="d-flex justify-content-center gap-3">
                        <a href="estudiante.jsp" class="btn btn-blanco btn-lg">Jugar de nuevo</a>
                        <a href="index.jsp" class="btn btn-dorado btn-lg">Volver al Inicio</a>
                    </div>
                </div>
            </div>
        </div>
    </main>
</body>
</html>