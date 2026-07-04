/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;

public class DBContext {
    
    // Adjust these parameters based on your local SQL Server setup
    private static final String HOSTNAME = "localhost";
    private static final String PORT = "1433";
    private static final String DATABASE = "Genshin_Assignment"; // Make sure this matches your DB name
    private static final String USERNAME = "sa";        // Your SQL Server username
    private static final String PASSWORD = "sa"; // Your SQL Server password

    /**
     * Establishes a connection to the SQL Server Database.
     * @return Connection object
     * @throws ClassNotFoundException if the JDBC Driver is missing
     * @throws SQLException if connection details are incorrect
     */
    public static Connection getConnection() throws ClassNotFoundException, SQLException {
        Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
        
        String url = String.format("jdbc:sqlserver://%s:%s;databaseName=%s;encrypt=true;trustServerCertificate=true;", 
                HOSTNAME, PORT, DATABASE);
        
        return DriverManager.getConnection(url, USERNAME, PASSWORD);
    }
}
