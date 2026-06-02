<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.finanzas.seguridad.usuario" %>
<%
    String correoSesion = (String) session.getAttribute("usuarioLogueado");
    if(correoSesion == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    usuario usu = new usuario();
    String nombreEstudiante = usu.obtenerNombre(correoSesion);
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gran Reto Final - Cerdito Digital</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="estilos/estilos.css">
    <script src="https://cdnjs.cloudflare.com/ajax/libs/drag-drop-touch/1.0.1/DragDropTouch.min.js"></script>
</head>
<body class="bg-claro">
    <header>
        <div class="d-flex align-items-center justify-content-between mb-4">
            <div style="flex: 1; text-align: left;">
                <img src="imagenes/logo.png" alt="Cerdito Digital" style="max-height: 100px;">
            </div>
            <div style="flex: 2; text-align: center;">
                <h1 class="titulo-header m-0">¡Hora de jugar, <%= nombreEstudiante %>!</h1>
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
                    <a href="inversion.jsp" class="btn btn-blanco">Inversión</a>
                </div>
            </div>
            <div class="nav-der">
                <div class="grupo-botones-nav">
                    <a href="salida.jsp" class="btn btn-dorado">Cerrar Sesión</a>
                </div>
            </div>
        </nav>
    </header>
    <main class="container px-4 mb-5">
        <div class="text-center mb-4">
            <h3 class="texto-oscuro-bold">El Clasificador Financiero</h3>
            <p class="text-muted">Arrastra cada objeto a su caja correcta. ¡Demuestra que eres un Súper Explorador!</p>
        </div>
        <div class="marcador-puntos">
            Puntuación: <span id="puntos">0</span> ⭐
        </div>
        <div class="zona-juego">
            <h5 class="text-center mb-3">Tus objetos:</h5>
            <div class="banco-items" id="bancoObjetos">
                <div class="item-arrastrable" draggable="true" data-tipo="deseo" id="item1">🎮 Videojuego Nuevo</div>
                <div class="item-arrastrable" draggable="true" data-tipo="necesidad" id="item2">🍞 Pan y Leche</div>
                <div class="item-arrastrable" draggable="true" data-tipo="ahorro" id="item3">💰 Monedas sobrantes</div>
                <div class="item-arrastrable" draggable="true" data-tipo="ahorro" id="item4">🐖 Billete de cumpleaños</div>
                <div class="item-arrastrable" draggable="true" data-tipo="necesidad" id="item5">📓 Cuadernos escolares</div>
                <div class="item-arrastrable" draggable="true" data-tipo="deseo" id="item6">🍬 Bolsa gigante de dulces</div>
                <div class="item-arrastrable" draggable="true" data-tipo="deseo" id="item7">🍗 Combo grande de KFC</div>
                <div class="item-arrastrable" draggable="true" data-tipo="necesidad" id="item8">👟 Zapatos para la escuela</div>
                <div class="item-arrastrable" draggable="true" data-tipo="ahorro" id="item9">🏦 Dinero en cuenta de banco</div>
                <div class="item-arrastrable" draggable="true" data-tipo="deseo" id="item10">💎 Gemas para cualquier Videojuego</div>
                <div class="item-arrastrable" draggable="true" data-tipo="ahorro" id="item11">🪙 Guardar parte del recreo</div>
                <div class="item-arrastrable" draggable="true" data-tipo="necesidad" id="item12">💊 Medicinas para la gripe</div>
            </div>
            <div class="contenedor-cajas">
                <div class="caja-clasificadora caja-ahorro" data-acepta="ahorro">
                    <h4 class="texto-verde">Ahorro</h4>
                    <p class="texto-1rem">Dinero guardado para el futuro</p>
                </div>
                <div class="caja-clasificadora caja-necesidad" data-acepta="necesidad">
                    <h4 class="texto-celeste">Necesidad</h4>
                    <p class="texto-1rem">Cosas básicas para vivir y estudiar</p>
                </div>
                <div class="caja-clasificadora caja-deseo" data-acepta="deseo">
                    <h4 class="texto-dorado">Deseo</h4>
                    <p class="texto-1rem">Gustos que podemos darnos a veces</p>
                </div>
            </div>
        </div>
        <div id="pantallaVictoria" class="text-center mt-4 d-none">
            <h2 class="texto-verde-bold">¡NIVEL COMPLETADO!</h2>
            <p>Clasificaste todo a la perfección.</p>
            <form action="victoria.jsp" method="POST">
                <input type="hidden" name="puntajeObtenido" id="inputPuntosFinales" value="0">
                <input type="hidden" name="retoSuperado" value="si">
                <button type="submit" class="btn btn-dorado btn-grande px-5 mt-3">Reclamar mi Medalla</button>
            </form>
        </div>
    </main>
    <script>
        const items = document.querySelectorAll('.item-arrastrable');
        const cajas = document.querySelectorAll('.caja-clasificadora');
        const marcador = document.getElementById('puntos');
        const pantallaVictoria = document.getElementById('pantallaVictoria');
        const inputPuntos = document.getElementById('inputPuntosFinales');
        let puntosActuales = 0;
        let itemsCorrectos = 0;
        const totalItems = items.length;
        items.forEach(item => {
            item.addEventListener('dragstart', (e) => {
                e.dataTransfer.setData('text/plain', e.target.id);
                setTimeout(() => e.target.style.opacity = '0.5', 0);
            });
            item.addEventListener('dragend', (e) => {
                e.target.style.opacity = '1';
            });
        });
        cajas.forEach(caja => {
            caja.addEventListener('dragover', (e) => {
                e.preventDefault(); 
                caja.classList.add('hovered');
            });
            caja.addEventListener('dragleave', () => {
                caja.classList.remove('hovered');
            });
            caja.addEventListener('drop', (e) => {
                e.preventDefault();
                caja.classList.remove('hovered');
                const idItem = e.dataTransfer.getData('text/plain');
                const itemArrastrado = document.getElementById(idItem);
                const tipoCorrecto = itemArrastrado.getAttribute('data-tipo');
                const tipoCaja = caja.getAttribute('data-acepta');
                if(tipoCorrecto === tipoCaja) {
                    caja.appendChild(itemArrastrado);
                    itemArrastrado.setAttribute('draggable', 'false'); 
                    itemArrastrado.style.background = '#e8f5e9';
                    itemArrastrado.style.borderColor = '#198754';
                    itemArrastrado.style.cursor = 'default';
                    puntosActuales += 100;
                    marcador.innerText = puntosActuales;
                    itemsCorrectos++;
                    if(itemsCorrectos === totalItems) {
                        inputPuntos.value = puntosActuales;
                        pantallaVictoria.classList.remove('d-none');
                    }
                } else {
                    itemArrastrado.classList.add('error-anim');
                    setTimeout(() => itemArrastrado.classList.remove('error-anim'), 300);
                    puntosActuales = Math.max(0, puntosActuales - 20);
                    marcador.innerText = puntosActuales;
                }
            });
        });
    </script>
    <footer>
        <p>&copy; 2026 Cerdito Digital</p>
    </footer>
</body>
</html>