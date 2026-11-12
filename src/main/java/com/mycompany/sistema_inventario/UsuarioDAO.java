package com.mycompany.sistema_inventario;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class UsuarioDAO {

    Conexion cn = new Conexion();
    Connection con;
    PreparedStatement ps;
    ResultSet rs;

    // Validar inicio de sesión
    public Usuario validar(String usuario, String clave) {

        Usuario u = null;

        String sql = "SELECT * FROM usuario "
                   + "WHERE usuario = ? "
                   + "AND clave = ? "
                   + "AND estado = 1";

        try {

            con = cn.getConnection();
            ps = con.prepareStatement(sql);

            ps.setString(1, usuario);
            ps.setString(2, clave);

            rs = ps.executeQuery();

            if (rs.next()) {

                u = new Usuario();

                u.setIdUsuario(rs.getInt("idUsuario"));
                u.setNombre(rs.getString("nombre"));
                u.setCorreo(rs.getString("correo"));
                u.setUsuario(rs.getString("usuario"));
                u.setClave(rs.getString("clave"));
                u.setRol(rs.getString("rol"));
                u.setEstado(rs.getInt("estado"));
            }

        } catch (Exception e) {

            System.out.println(
                "Error al validar usuario: "
                + e.getMessage()
            );
        }

        return u;
    }
}