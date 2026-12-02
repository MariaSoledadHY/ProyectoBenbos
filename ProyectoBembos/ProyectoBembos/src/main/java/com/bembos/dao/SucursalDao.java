
package com.bembos.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.bembos.databases.Conexion;
import com.bembos.entidades.Sucursal;

public class SucursalDao {

    public boolean registrar(Sucursal sucursal) {

        String sql = "INSERT INTO Sucursal "
                + "(nombre, region, provincia, distrito, direccion, "
                + "gerente, dniGerente, estado) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection cn = Conexion.getConnection()) {

            if (cn == null) {
                return false;
            }

            try (PreparedStatement ps = cn.prepareStatement(sql)) {

                ps.setString(1, sucursal.getNombre());
                ps.setString(2, sucursal.getRegion());
                ps.setString(3, sucursal.getProvincia());
                ps.setString(4, sucursal.getDistrito());
                ps.setString(5, sucursal.getDireccion());
                ps.setString(6, sucursal.getGerente());
                ps.setString(7, sucursal.getDniGerente());
                ps.setBoolean(8, sucursal.isEstado());

                return ps.executeUpdate() > 0;
            }

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<Sucursal> listar() {

        List<Sucursal> lista = new ArrayList<>();

        String sql = "SELECT * FROM Sucursal ORDER BY idSucursal DESC";

        try (Connection cn = Conexion.getConnection()) {

            if (cn == null) {
                return lista;
            }

            try (PreparedStatement ps = cn.prepareStatement(sql);
                 ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    Sucursal s = new Sucursal();

                    s.setIdSucursal(rs.getInt("idSucursal"));
                    s.setNombre(rs.getString("nombre"));
                    s.setRegion(rs.getString("region"));
                    s.setProvincia(rs.getString("provincia"));
                    s.setDistrito(rs.getString("distrito"));
                    s.setDireccion(rs.getString("direccion"));
                    s.setFechaRegistro(
                        rs.getTimestamp("fechaRegistro")
                    );
                    s.setGerente(rs.getString("gerente"));
                    s.setDniGerente(rs.getString("dniGerente"));
                    s.setEstado(rs.getBoolean("estado"));

                    lista.add(s);
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return lista;
    }
}
