<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ingreso - Cerdito Digital</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="estilos/estilos.css">
</head>
<body>
    <header class="header-pequeno d-flex align-items-center justify-content-center gap-3">
        <img src="imagenes/logo.png" alt="Cerdito Digital" style="max-height: 80px;">
        <h2 class="m-0">¡Bienvenido de vuelta!</h2>
    </header>
    <main>
        <div class="tarjeta-categoria caja-formulario borde-dorado">
            <h3 class="mb-4">Iniciar Sesión</h3>
            <% if(request.getParameter("error") != null) { %>
            <div class="alert text-danger mb-3 alerta-error">
                Correo o contraseña incorrectos.
            </div>
            <% } %>
            <% if(request.getParameter("existe") != null) { %>
            <div class="alert mb-3 alerta-advertencia">
                ¡Ese correo ya está registrado! Por favor, ingresa con tu contraseña.
            </div>
            <% } %>
            <form action="validar.jsp" method="POST">
                <div class="grupo-input">
                    <label for="correo" class="form-label">Correo Electrónico:</label>
                    <input type="email" id="correo" name="correo" class="form-control" required placeholder="ejemplo@correo.com">
                </div>
                <div class="grupo-input">
                    <label for="clave" class="form-label">Contraseña:</label>
                    <input type="password" id="clave" name="clave" class="form-control" required placeholder="********">
                </div>
                <div class="grupo-botones-form">
                    <button type="submit" class="btn btn-dorado btn-grande btn-ancho">Ingresar</button>
                    <a href="index.jsp" class="btn btn-blanco btn-ancho">Volver al Inicio</a>
                </div>
            </form>
        </div>
        <div class="contenedor-boton-final">
            <p>¿Aún no tienes cuenta? <a href="registro.jsp" class="link-destacado">Regístrate aquí</a></p>
        </div>
    </main>
    <footer>
        <p>&copy; 2026 Cerdito Digital</p>
    </footer>
</body>
</html>