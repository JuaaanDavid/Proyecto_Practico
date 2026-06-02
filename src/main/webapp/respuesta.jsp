<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.finanzas.seguridad.usuario" %>
<%@ page import="java.sql.*" %>
<%@ page import="com.finanzas.datos.conexion" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Resultado - Finanzas ODS 4</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="estilos/estilos.css">
</head>
<body>
    <header class="header-pequeno">
        <h2 class="m-0">Estado del Registro</h2>
    </header>
    <main>
        <div class="tarjeta-categoria caja-formulario borde-verde">
            <%
                String txtNombre = request.getParameter("nombre");
                String txtApellido = request.getParameter("apellido");
                String txtCorreo = request.getParameter("correo");
                String txtClave = request.getParameter("clave");
                String txtRol = "estudiante"; 
                usuario nuevoUsuario = new usuario(txtNombre, txtApellido, txtCorreo, txtClave, txtRol);
                if(nuevoUsuario.existeCorreo(txtCorreo)) {
                    response.sendRedirect("login.jsp?existe=1");
                    return; 
                }
                String resultado = nuevoUsuario.insertarUsuario();
                if(resultado.equals("Inserción correcta")) {
                    try {
                        conexion miConexion = new conexion();
                        Connection conn = miConexion.getConexion();
                        PreparedStatement psBit = conn.prepareStatement("INSERT INTO bitacora (id_usuario, accion) SELECT id_usuario, 'Se registró en el sistema' FROM usuarios WHERE correo = ?");
                        psBit.setString(1, txtCorreo);
                        psBit.executeUpdate();
                        psBit.close();
                        conn.close();
                    } catch(Exception e) { System.out.println("Error bitacora: " + e.getMessage()); }
            %>
                <h3 class="text-success mb-3">¡Registro Completado!</h3>
                <p>Te has registrado con éxito, <strong><%= txtNombre %> <%= txtApellido %></strong>.</p>
                <p class="texto-ayuda mb-4 texto-1rem">Ya puedes iniciar sesión con tu correo electrónico.</p>
                <div class="grupo-botones-form">
                    <a href="login.jsp" class="btn btn-dorado btn-ancho">Ir al Login</a>
                </div>
            <%
                } else {
            %>
                <script>document.querySelector('.caja-formulario').style.borderTopColor = '#c5192d';</script>
                <h3 class="text-danger mb-3">No se pudo registrar</h3>
                <p>Ocurrió un inconveniente al intentar guardar los datos.</p>
                <div class="recurso-interactivo caja-error-tecnico">
                    <strong>Detalle del error técnico:</strong> <br>
                    <%= resultado %>
                </div>
                <div class="grupo-botones-form">
                    <a href="registro.jsp" class="btn btn-blanco btn-ancho">Volver a intentar</a>
                </div>
            <%
                }
            %>
        </div>
    </main>
</body>
</html>