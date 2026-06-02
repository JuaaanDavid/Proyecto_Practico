<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Inversión - Cerdito Digital</title>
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
                <h1 class="titulo-header pb-5px m-0">El Poder de Invertir</h1>
                <p class="m-0">Haz que tus monedas crezcan como si fueran las semillas de un árbol gigante.</p>
            </div>
            <div style="flex: 1;"></div>
        </div>
        <nav>
            <div class="nav-izq"></div>
            <div class="nav-centro">
                <div class="grupo-botones-nav">
                    <a href="index.jsp" class="btn btn-blanco">Inicio</a>
                    <a href="ahorro.jsp" class="btn btn-blanco">Ahorro</a>
                    <a href="gastos.jsp" class="btn btn-blanco">Gastos</a>
                    <a href="inversion.jsp" class="btn btn-blanco btn-blanco-info">Inversión</a>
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
                <h2 class="texto-info-bold">¡Pon a trabajar tu dinero!</h2>
                <div class="texto-ninos">
                    <p>Ahorrar es genial, pero la inversión es el paso de los verdaderos maestros. Consiste en usar tu dinero hoy en algo que te dará aún <strong>más dinero en el futuro.</strong></p>
                    <p>Imagina que tienes una granja. Si te comes todas las semillas (Gasto), no pasará nada. Si las guardas en una caja (Ahorro), estarán seguras. Pero si las <strong>plantas</strong> en la tierra (Inversión), el próximo año tendrás árboles llenos de frutas para ti.</p>
                    <div class="alert mt-4 alerta-info">
                        <strong>Los bancos y negocios:</strong><br>
                        Muchas veces invertimos dejando nuestro dinero en bancos o apoyando buenas ideas de otras personas para que nuestro dinero crezca poco a poco.
                    </div>
                </div>
            </div>
            <div class="col-md-6 mt-4 mt-md-0">
                <div class="tarjeta-categoria borde-celeste">
                    <h4 class="mb-3 text-center texto-celeste">Explora un banco por dentro</h4>
                    <div class="recurso-interactivo">
                        <iframe title="3d Bank" src="https://sketchfab.com/models/19618b8f74cc46769328a4a4e5dc0e76/embed?autostart=1&camera=0"></iframe>
                    </div>
                </div>
            </div>
        </div>
        <div class="text-center mt-5 caja-final-reto">
            <h3 class="mb-3">¡Has completado toda la teoría!</h3>
            <p class="texto-11rem-gris">Es hora de demostrar lo que sabes en el desafío exclusivo.</p>
            <% 
                if(session.getAttribute("usuarioLogueado") != null) { 
                    String rolReto = (String) session.getAttribute("rolUsuario");
                    boolean esAdminReto = (rolReto != null && (rolReto.equals("administrador") || rolReto.equals("admin")));
                    String rutaReto = esAdminReto ? "admin.jsp" : "estudiante.jsp";
            %>
                <a href="<%= rutaReto %>" class="btn btn-dorado btn-lg mt-2 px-5 py-3 btn-texto-grande">¡IR AL RETO FINAL!</a>
            <% } else { %>
                <a href="registro.jsp" class="btn btn-dorado btn-lg mt-2 px-5 py-3 btn-texto-grande">¡DESBLOQUEAR EL RETO FINAL!</a>
            <% } %>
        </div>
    </main>
    <footer>
        <p>&copy; 2026 Cerdito Digital</p>
    </footer>
</body>
</html>