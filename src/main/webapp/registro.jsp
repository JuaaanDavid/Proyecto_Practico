<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Únete - Cerdito Digital</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="estilos/estilos.css">
</head>
<body>
    <header class="header-pequeno d-flex align-items-center justify-content-center gap-3">
        <img src="imagenes/logo.png" alt="Cerdito Digital" style="max-height: 80px;">
        <h2 class="m-0">Comienza tu Aventura</h2>
    </header>
    <main>
        <div class="tarjeta-categoria caja-formulario borde-dorado">
            <p class="texto-ayuda mb-4 texto-1rem">Crea tu cuenta para aprender sobre el dinero de forma divertida.</p>
            <form action="respuesta.jsp" method="POST">
                <div class="grupo-input">
                    <label for="nombre" class="form-label">Escribe tu nombre:</label>
                    <input type="text" class="form-control" id="nombre" name="nombre" placeholder="Ej. Mateo" required>
                </div>
                <div class="grupo-input">
                    <label for="apellido" class="form-label">Escribe tu apellido:</label>
                    <input type="text" class="form-control" id="apellido" name="apellido" placeholder="Ej. Torres" required>
                </div>
                <div class="grupo-input">
                    <label for="correo" class="form-label">Escribe tu correo electrónico:</label>
                    <input type="email" class="form-control" id="correo" name="correo" placeholder="correo@ejemplo.com" required>
                </div>
                <div class="grupo-input">
                    <label for="clave" class="form-label">Crea una contraseña:</label>
                    <input type="password" class="form-control" id="clave" name="clave" minlength="8" placeholder="Inventa una contraseña" required>
                    <span class="texto-ayuda">Debe tener mínimo 8 caracteres.</span>
                </div>
                <div class="grupo-botones-form">
                    <button type="submit" class="btn btn-dorado btn-grande btn-ancho">Crear mi Cuenta</button>
                    <a href="index.jsp" class="btn btn-blanco btn-ancho">Volver al Inicio</a>
                </div>
            </form>
        </div>
        <div class="contenedor-boton-final">
            <p>¿Ya tienes cuenta? <a href="login.jsp" class="link-destacado">Ingresa aquí</a></p>
        </div>
    </main>
    <footer>
        <p>&copy; 2026 Cerdito Digital</p>
    </footer>
</body>
</html>