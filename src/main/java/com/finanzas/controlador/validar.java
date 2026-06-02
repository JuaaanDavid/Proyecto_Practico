package com.finanzas.controlador;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.finanzas.seguridad.usuario;

@WebServlet("/validar")
public class validar extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
        String correo = request.getParameter("correo");
        String clave = request.getParameter("clave");
        
        usuario usu = new usuario();
        String rol = usu.verificarUsuario(correo, clave);
   
        if(rol != null && !rol.equals("")) {

            String rolLimpio = rol.trim().toLowerCase(); 
            
            HttpSession sesion = request.getSession();
            sesion.setAttribute("usuarioLogueado", correo);
            sesion.setAttribute("rolUsuario", rolLimpio);

            if(rolLimpio.equals("administrador") || rolLimpio.equals("admin")) {
                response.sendRedirect("admin.jsp");
            } else {
                response.sendRedirect("estudiante.jsp");
            }
        } else {
            response.sendRedirect("login.jsp?error=1");
        }
    }
}
