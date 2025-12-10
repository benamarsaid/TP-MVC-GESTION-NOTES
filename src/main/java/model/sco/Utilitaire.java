package model.sco;

import java.sql.Connection;
import java.sql.DriverManager;

public class Utilitaire {

    public static Connection getConnection() {
        Connection conn = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            String url = "jdbc:mysql://localhost:3306/SCOLARITEH?useSSL=false&serverTimezone=UTC";
            String user = "root";
            String pass = "574163";   // إلا عندك password ديرو هنا

            conn = DriverManager.getConnection(url, user, pass);
            System.out.println("✅ Connexion MySQL OK");
        } catch (Exception e) {
            System.out.println("❌ Erreur connexion DB");
            e.printStackTrace();
        }

        return conn;
    }
}