package bibliotheque;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DatabaseConnection {
    // Chaîne de connexion avec ajout du paramètre timezone
    private static final String DB_URL = "jdbc:mysql://127.0.0.1:3306/bibliotheque?serverTimezone=UTC"; // Remplace "gestpr" par le nom de ta base
    private static final String DB_USER = "root"; // Ton utilisateur MySQL
    private static final String DB_PASSWORD = ""; // Ton mot de passe MySQL

    // Méthode pour obtenir la connexion à la base de données
    public static Connection getConnection() throws SQLException {
        try {
            // Charger le driver MySQL
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            // Gérer l'exception si le driver n'est pas trouvé
            System.err.println("Driver MySQL non trouvé : " + e.getMessage());
            e.printStackTrace();
        }
        
        // Retourner la connexion à la base de données
        return DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
    }
}
