package com.finanzas.seguridad;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.finanzas.datos.conexion;

public class usuario {
    
    private String nombre;
    private String apellido;
    private String correo;
    private String clave;
    private String rol;
    
    public usuario() {}

    public usuario(String nombre, String apellido, String correo, String clave, String rol) {
        this.nombre = nombre;
        this.apellido = apellido;
        this.correo = correo;
        this.clave = clave;
        this.rol = rol;
    }

    
    public String getNombre() {
		return nombre;
	}

	public void setNombre(String nombre) {
		this.nombre = nombre;
	}

	public String getApellido() {
		return apellido;
	}

	public void setApellido(String apellido) {
		this.apellido = apellido;
	}

	public String getCorreo() {
		return correo;
	}

	public void setCorreo(String correo) {
		this.correo = correo;
	}

	public String getClave() {
		return clave;
	}

	public void setClave(String clave) {
		this.clave = clave;
	}

	public String getRol() {
		return rol;
	}

	public void setRol(String rol) {
		this.rol = rol;
	}

	public String insertarUsuario() {
        String result = "";
        conexion con = new conexion();
        PreparedStatement pr = null;
        String sql = "INSERT INTO usuarios (nombre, apellido, correo, clave, rol) VALUES(?,?,?,?,?)";

        try {
            pr = con.getConexion().prepareStatement(sql);
            pr.setString(1, this.getNombre());
            pr.setString(2, this.getApellido());
            pr.setString(3, this.getCorreo());
            pr.setString(4, this.getClave());
            pr.setString(5, this.getRol());
            
            if(pr.executeUpdate() == 1) {
                result = "Inserción correcta";
            } else {
                result = "Error en la inserción";
            }
        } catch(Exception ex) {
            result = ex.getMessage();
        } finally {
            try {
                if(pr != null) pr.close();
                if(con.getConexion() != null) con.getConexion().close();
            } catch(Exception ex) {
                System.out.print(ex.getMessage());
            }
        }
        return result;
    }
	
	public String verificarUsuario(String correo, String clave) {
        String rolEncontrado = "";
        conexion con = new conexion();
        PreparedStatement pr = null;
        ResultSet rs = null;
        String sql = "SELECT rol FROM usuarios WHERE correo = ? AND clave = ?";
        
        try {
            pr = con.getConexion().prepareStatement(sql);
            pr.setString(1, correo);
            pr.setString(2, clave);
            rs = pr.executeQuery();
            
            if(rs.next()) {
                rolEncontrado = rs.getString("rol"); // Nos devuelve si es 'estudiante' o 'administrador'
            }
        } catch(Exception ex) {
            System.out.println("Error en login: " + ex.getMessage());
        } finally {
            try {
                if(rs != null) rs.close();
                if(pr != null) pr.close();
                if(con.getConexion() != null) con.getConexion().close();
            } catch(Exception ex) {
                System.out.print(ex.getMessage());
            }
        }
        return rolEncontrado;
    }
	
	public String obtenerNombre(String correoBusqueda) {
        String nombreEncontrado = "Explorador";
        conexion con = new conexion();
        PreparedStatement pr = null;
        ResultSet rs = null;
        String sql = "SELECT nombre FROM usuarios WHERE correo = ?";

        try {
            pr = con.getConexion().prepareStatement(sql);
            pr.setString(1, correoBusqueda);
            rs = pr.executeQuery();
            
            if(rs.next()) {
                nombreEncontrado = rs.getString("nombre"); // Sacamos el nombre de la BD
            }
        } catch(Exception ex) {
            System.out.println("Error al obtener nombre: " + ex.getMessage());
        } finally {
            try {
                if(rs != null) rs.close();
                if(pr != null) pr.close();
                if(con.getConexion() != null) con.getConexion().close();
            } catch(Exception ex) {
                System.out.print(ex.getMessage());
            }
        }
        return nombreEncontrado;
    }
	
    public boolean existeCorreo(String correoBusqueda) {
        boolean existe = false;
        conexion con = new conexion();
        PreparedStatement pr = null;
        ResultSet rs = null;
        String sql = "SELECT correo FROM usuarios WHERE correo = ?";

        try {
            pr = con.getConexion().prepareStatement(sql);
            pr.setString(1, correoBusqueda);
            rs = pr.executeQuery();
            
            if(rs.next()) {
                existe = true;
            }
        } catch(Exception ex) {
            System.out.println("Error al verificar correo duplicado: " + ex.getMessage());
        } finally {
            try {
                if(rs != null) rs.close();
                if(pr != null) pr.close();
                if(con.getConexion() != null) con.getConexion().close();
            } catch(Exception ex) {
                System.out.print(ex.getMessage());
            }
        }
        return existe;
    }
}