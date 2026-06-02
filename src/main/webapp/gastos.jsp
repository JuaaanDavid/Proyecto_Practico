<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gastos Inteligentes - Cerdito Digital</title>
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
                <h1 class="titulo-header pb-5px m-0">Gastos Inteligentes</h1>
                <p class="m-0">Aprende a diferenciar entre lo que necesitas y lo que simplemente deseas.</p>
            </div>
            <div style="flex: 1;"></div>
        </div>
        <nav>
            <div class="nav-izq"></div>
            <div class="nav-centro">
                <div class="grupo-botones-nav">
                    <a href="index.jsp" class="btn btn-blanco">Inicio</a>
                    <a href="ahorro.jsp" class="btn btn-blanco">Ahorro</a>
                    <a href="gastos.jsp" class="btn btn-blanco btn-blanco-dorado">Gastos</a>
                    <a href="inversion.jsp" class="btn btn-blanco">Inversión</a>
                </div>
            </div>
            <div class="nav-der">
                <div class="grupo-botones-nav">
                    <% if(session.getAttribute("usuarioLogueado") != null) { %>
                        <a href="salida.jsp" class="btn btn-dorado">Cerrar Sesión</a>
                    <% } else { %>
                        <a href="login.jsp" class="btn btn-blanco">Ingresar</a>
                        <a href="registro.jsp" class="btn btn-blanco btn-blanco-verde">Regístrate</a>
                    <% } %>
                </div>
            </div>
        </nav>
    </header>
    <main class="container mt-5 mb-5">
        <div class="row align-items-center">
            <div class="col-md-6 pe-md-5">
                <h2 class="texto-dorado-bold">Necesidades vs Deseos</h2>
                <div class="texto-ninos">
                    <p>Cada vez que vayas a comprar algo, tienes que encender el foco de las ideas en tu cabeza y hacerte una pregunta mágica: <strong>¿Realmente lo necesito para vivir, o solo es algo que deseo tener un ratito?</strong></p>
                    <ul class="lista-sin-vinetas">
                        <li class="mb-2"> <strong>Necesidad:</strong> Comida, ropa, útiles para la escuela. ¡Cosas que no te pueden faltar!</li>
                        <li><strong>Deseo:</strong> El último videojuego, un dulce extra o un juguete de moda.</li>
                    </ul>
                    <div class="alert mt-4 alerta-amarilla">
                        <strong>¡Cuidado!</strong> No está mal comprar algo que deseas, pero los súper exploradores financieros siempre compran primero lo que necesitan.
                    </div>
                </div>
            </div>
            <div class="col-md-6 mt-4 mt-md-0">
                <div class="tarjeta-categoria borde-amarillo">
                    <h4 class="mb-3 text-center texto-dorado">Enciende tus buenas ideas</h4>
                    <div class="recurso-interactivo altura-320">
                        <iframe title="Idea lamp" src="https://sketchfab.com/models/4c2b7bdc188e4c74b5392e4d967a1a0a/embed?autostart=1&camera=0"></iframe>
                    </div>
                    <div class="audio-player">
                        <span class="font-24">🎧</span>
                        <audio controls>
                            <source src="imagenes/audio/audio.mp3" type="audio/mpeg">
                            Tu navegador no soporta el audio.
                        </audio>
                    </div>
                </div>
            </div>
        </div>
        <div class="text-center mt-5">
            <h4 class="mb-3">¡Ya casi eres un experto!</h4>
            <a href="inversion.jsp" class="btn btn-dorado btn-lg">Última Lección: Inversión</a>
        </div>
    </main>
    <footer>
        <p>&copy; 2026 Cerdito Digital</p>
    </footer>
</body>
</html>