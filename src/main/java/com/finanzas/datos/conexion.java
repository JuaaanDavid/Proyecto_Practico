package com.finanzas.datos;

import java.sql.*;

public class conexion {
    private Statement St; 
    private String driver;
    private String user;
    private String pwd;
    private String cadena;
    private Connection con;

    public String getDriver(){ 
    	return this.driver; 
    }
    public String getUser(){ 
    	return this.user; 
    }
    public String getPwd(){ 
    	return this.pwd; 
    }
    public String getCadena(){ 
    	return this.cadena; 
    }
    public Connection getConexion(){ 
    	return this.con; 
    }
    
    public conexion() {
        this.driver = "org.postgresql.Driver";
        this.user = "postgres";
        this.pwd = "1234"; 
        this.cadena = "jdbc:postgresql://localhost:5432/bd_finanzas"; 
        this.con = this.crearConexion();    
    }
    
    Connection crearConexion() {
        try {
            Class.forName("org.postgresql.Driver");
        } catch (ClassNotFoundException e) {
            System.out.println("Error de Driver: " + e.getMessage());
        }
        
        try {
            Connection con = DriverManager.getConnection(getCadena(), getUser(), getPwd());
            return con;
        } catch(Exception ee) {
            System.out.println("Error de Conexión: " + ee.getMessage());
            return null;
        }
    }

    public String Ejecutar(String sql) {
        String result = "";
        try {
            St = getConexion().createStatement();
            if (St.execute(sql)) {
                result = "Operacion realizada con exito";
            } else {
                result = "Se ha producido un error";
            }
        } catch(Exception ex) {
            result += ex.getMessage();
        }
        return result;
    }

    public ResultSet Consulta(String sql) {
        String error = "";
        ResultSet reg = null;
        try {
            St = getConexion().createStatement();
            reg = St.executeQuery(sql);
        } catch(Exception ee) {
            error = ee.getMessage();
        }
        return reg;
    }
}