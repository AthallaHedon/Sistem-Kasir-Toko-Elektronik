package koneksi;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

/**
 * @author Kelompok 5
 */
public class koneksi {
    private static Connection mysqlkoneksi;

    public static Connection getConnection() throws SQLException {
        // PERBAIKAN: Cek apakah koneksi null ATAU sudah tertutup (isClosed)
        if (mysqlkoneksi == null || mysqlkoneksi.isClosed()) {
            try {
                String url = "jdbc:mysql://localhost:3306/db_electronicshop"; 
                String user = "root";
                String pass = ""; 
                
                // Memakai driver versi lama (sesuai setelan Anda)
                Class.forName("com.mysql.jdbc.Driver");
                mysqlkoneksi = DriverManager.getConnection(url, user, pass);
                System.out.println("Koneksi Baru Berhasil Dibuat.");
            } catch (Exception e) {
                System.out.println("Koneksi ke Database Gagal: " + e.getMessage());
                throw new SQLException(e.getMessage());
            }
        }
        return mysqlkoneksi;
    }
}