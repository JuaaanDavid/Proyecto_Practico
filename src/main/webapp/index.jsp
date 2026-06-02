<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Cerdito Digital - Inicio</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="estilos/estilos.css">
</head>
<body>
    <header>
        <div class="d-flex align-items-center justify-content-between mb-4">
            <div style="flex: 1; text-align: left;">
                <img src="imagenes/logo.png" alt="Cerdito Digital" style="max-height: 110px;">
            </div>
            <div style="flex: 2; text-align: center;">
                <h1 class="titulo-header pb-5px m-0">Cerdito Digital</h1>
                <p class="m-0">Aprende a ahorrar, planificar tus gastos y tomar el control de tu futuro financiero.</p>
            </div>
            <div style="flex: 1;"></div>
        </div>
        <nav>
            <div class="nav-izq"></div>
            <div class="nav-centro">
                <div class="grupo-botones-nav">
                    <a href="index.jsp" class="btn btn-blanco btn-blanco-verde">Inicio</a>
                    <a href="ahorro.jsp" class="btn btn-blanco">Ahorro</a>
                    <a href="gastos.jsp" class="btn btn-blanco">Gastos</a>
                    <a href="inversion.jsp" class="btn btn-blanco">Inversión</a>
                </div>
            </div>
            <div class="nav-der">
                <div class="grupo-botones-nav">
                    <% 
                        if(session.getAttribute("usuarioLogueado") != null) { 
                            String rolActual = (String) session.getAttribute("rolUsuario");
                            boolean esAdmin = (rolActual != null && (rolActual.equals("administrador") || rolActual.equals("admin")));
                            if(esAdmin) {
                    %>
                                <a href="admin.jsp" class="btn btn-blanco btn-blanco-morado">Ir a mi Panel</a>
                    <% 
                            } 
                    %>
                        <a href="salida.jsp" class="btn btn-dorado">Cerrar Sesión</a>
                    <% } else { %>
                        <a href="login.jsp" class="btn btn-blanco">Ingresar</a>
                        <a href="registro.jsp" class="btn btn-blanco btn-blanco-verde">Regístrate</a>
                    <% } %>
                </div>
            </div>
        </nav>
    </header>
    <main class="container-fluid px-5">
        <div class="row mt-4">
            <div class="col-lg-4 mb-4">
                <div class="tarjeta-categoria h-100" id="ahorro">
                    <h3 class="texto-verde">1. El Arte de Ahorrar</h3>
                    <p>Descubre estrategias sencillas para guardar dinero y alcanzar tus metas más rápido de lo que crees.</p>
                    <span class="badge bg-success mb-2">Lección Disponible</span>
                    <div class="recurso-interactivo altura-230">
                        <img src="imagenes/ahorro.jpg" alt="Imagen representativa de ahorro">
                    </div>
                </div>
            </div>
            <div class="col-lg-4 mb-4">
                <div class="tarjeta-categoria h-100 borde-amarillo" id="gastos">
                    <h3 class="texto-dorado">2. Gastos Inteligentes</h3>
                    <p>Aprende la diferencia real entre lo que necesitas para vivir y las cosas que simplemente deseas.</p>
                    <span class="badge bg-warning text-dark mb-2">Módulo Educativo</span>
                    <div class="recurso-interactivo altura-230">
                        <img src="imagenes/inteligente.jpg" alt="Imagen representativa de gastos inteligentes">
                    </div>
                </div>
            </div>
            <div class="col-lg-4 mb-4">
                <div class="tarjeta-categoria h-100 borde-celeste" id="inversion">
                    <h3 class="texto-celeste">3. Inversión</h3>
                    <p>Entiende cómo funciona el crecimiento del dinero a largo plazo y pon tus ahorros a trabajar.</p>
                    <span class="badge bg-info text-dark mb-2">Aprende Más</span>
                    <div class="recurso-interactivo altura-230">
                        <img src="imagenes/inversion.jpg" alt="Imagen representativa de inversión">
                    </div>
                </div>
            </div>
        </div>
        <div class="row justify-content-center mt-3 mb-4">
            <div class="col-lg-6 col-md-8">
                <div class="tarjeta-video text-center">
                    <h4 class="titulo-morado-bold">¡Mira este video antes de empezar! 🎬</h4>
                    <p class="text-muted mb-3 texto-095rem">Descubre por qué es tan importante aprender a manejar tus monedas desde hoy.</p>
                    <div class="ratio ratio-16x9">
                        <iframe src="https://www.youtube.com/embed/X38MGyuc0ds" title="YouTube video player" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" allowfullscreen></iframe>
                    </div>
                </div>
            </div>
        </div>
        <div class="contenedor-boton-final mt-2 mb-5">
            <% 
                if(session.getAttribute("usuarioLogueado") != null) { 
                    String rolAventura = (String) session.getAttribute("rolUsuario");
                    boolean esAdminAventura = (rolAventura != null && (rolAventura.equals("administrador") || rolAventura.equals("admin")));
                    String rutaAventura = esAdminAventura ? "admin.jsp" : "estudiante.jsp";
            %>
                <a href="<%= rutaAventura %>" class="btn btn-dorado btn-grande px-5">¡Ir al Reto Final!</a>
            <% } else { %>
                <a href="registro.jsp" class="btn btn-dorado btn-grande px-5">Empezar la Aventura</a>
            <% } %>
        </div>
    </main>
    <footer>
        <p>&copy; 2026 Cerdito Digital</p>
    </footer>
</body>
</html>