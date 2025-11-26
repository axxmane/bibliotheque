package bibliotheque;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class LivreDAO {

    private static final String URL = "jdbc:mysql://localhost:3306/bibliotheque";
    private static final String USER = "root";
    private static final String PASSWORD = ""; 

    
    public boolean ajouterLivre(Livre livre) {
        String sql = "INSERT INTO livre (titre, auteur, isbn) VALUES (?, ?, ?)";

        try (Connection connection = DriverManager.getConnection(URL, USER, PASSWORD);
             PreparedStatement preparedStatement = connection.prepareStatement(sql)) {

            preparedStatement.setString(1, livre.getTitre());
            preparedStatement.setString(2, livre.getAuteur());
            preparedStatement.setString(3, livre.getIsbn());

            int rowsInserted = preparedStatement.executeUpdate();
            return rowsInserted > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    
    public void modifierLivre(Livre livre) {
        String sql = "UPDATE livre SET titre = ?, auteur = ?, isbn = ? WHERE id = ?";

        try (Connection connection = DriverManager.getConnection(URL, USER, PASSWORD);
             PreparedStatement preparedStatement = connection.prepareStatement(sql)) {

            preparedStatement.setString(1, livre.getTitre());
            preparedStatement.setString(2, livre.getAuteur());
            preparedStatement.setString(3, livre.getIsbn());
            preparedStatement.setInt(4, livre.getId());

            int rowsAffected = preparedStatement.executeUpdate();
            System.out.println(rowsAffected + " livre modifié avec succès.");
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    
    public void supprimerLivre(int id) {
        String sql = "DELETE FROM livre WHERE id = ?";

        try (Connection connection = DriverManager.getConnection(URL, USER, PASSWORD);
             PreparedStatement preparedStatement = connection.prepareStatement(sql)) {

            preparedStatement.setInt(1, id);

            int rowsAffected = preparedStatement.executeUpdate();
            System.out.println(rowsAffected + " livre supprimé avec succès.");
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    
    public List<Livre> getAllLivres() {
        List<Livre> listeLivres = new ArrayList<>();
        String sql = "SELECT * FROM livre";

        try (Connection connection = DriverManager.getConnection(URL, USER, PASSWORD);
             Statement statement = connection.createStatement();
             ResultSet resultSet = statement.executeQuery(sql)) {

            while (resultSet.next()) {
                int id = resultSet.getInt("id");
                String titre = resultSet.getString("titre");
                String auteur = resultSet.getString("auteur");
                String isbn = resultSet.getString("isbn");

                listeLivres.add(new Livre(id, titre, auteur, isbn));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return listeLivres;
    }

    
    public boolean verifierAdmin(String username, String password) {
        String sql = "SELECT * FROM admin WHERE username = ? AND password = ?";

        try (Connection connection = DriverManager.getConnection(URL, USER, PASSWORD);
             PreparedStatement preparedStatement = connection.prepareStatement(sql)) {

            preparedStatement.setString(1, username);
            preparedStatement.setString(2, password); 

            ResultSet resultSet = preparedStatement.executeQuery();
            return resultSet.next(); // 

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false; 
    }
}
