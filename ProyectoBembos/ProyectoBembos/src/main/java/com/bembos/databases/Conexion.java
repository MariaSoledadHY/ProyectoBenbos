
package com.bembos.databases;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class Conexion {

    private static final String URL =
        "jdbc:sqlserver://localhost:1433;"
        + "databaseName=BD_Bembos;"
        + "encrypt=true;"
        + "trustServerCertificate=true";

    private static final String USER = "sa";
    private static final String PASSWORD = "Pr0y3ct0.@";

    public static Connection getConnection() {

        Connection conexion = null;

        try {
            Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
            conexion = DriverManager.getConnection(
                URL, USER, PASSWORD
            );
            System.out.println("Conexión exitosa a SQL Server");
        } catch (ClassNotFoundException | SQLException e) {
            System.out.println("Error de conexión: " + e.getMessage());

        }

        return conexion;
    }
}
