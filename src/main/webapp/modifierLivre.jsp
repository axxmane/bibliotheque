<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="bibliotheque.LivreDAO, bibliotheque.Livre" %>

<%
    // Récupérer l'ID du livre depuis la requête
    String idParam = request.getParameter("id");

    Livre livre = null;

    if (idParam != null && !idParam.isEmpty()) {
        try {
            int id = Integer.parseInt(idParam);

            // Récupérer le livre depuis la base de données
            LivreDAO livreDAO = new LivreDAO();
            for (Livre l : livreDAO.getAllLivres()) {
                if (l.getId() == id) {
                    livre = l;
                    break;
                }
            }

            if (livre == null) {
                out.println("<p>Erreur : Aucun livre trouvé avec cet ID.</p>");
            }
        } catch (NumberFormatException e) {
            out.println("<p>ID invalide. Veuillez vérifier l'URL.</p>");
        }
    } else {
        out.println("<p>Erreur : Aucun ID fourni.</p>");
    }
%>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Modifier un Livre</title>
    <style>
        body {
            font-family: 'Arial', sans-serif;
            background-color: #f4f4f9;
            color: #333;
            margin: 0;
            padding: 0;
            display: flex;
            flex-direction: column;
            align-items: center;
            padding: 20px;
        }
        h1 {
            color: #4CAF50;
            margin-bottom: 20px;
        }
        form {
            background-color: #fff;
            max-width: 400px;
            width: 100%;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            border: 1px solid #ddd;
        }
        label {
            display: block;
            margin-bottom: 8px;
            font-weight: bold;
        }
        input[type="text"], input[type="submit"] {
            width: calc(100% - 20px);
            padding: 10px;
            margin-bottom: 15px;
            box-sizing: border-box;
            border: 1px solid #ccc;
            border-radius: 5px;
            font-size: 16px;
        }
        input[type="text"]:focus {
            border-color: #4CAF50;
            outline: none;
            box-shadow: 0 0 5px rgba(76, 175, 80, 0.5);
        }
        input[type="submit"] {
            background-color: #4CAF50;
            color: white;
            font-size: 16px;
            border: none;
            cursor: pointer;
        }
        input[type="submit"]:hover {
            background-color: #45a049;
        }
        .error-message {
            color: red;
            font-weight: bold;
        }
    </style>
</head>
<body>
    <h1>Modifier un Livre</h1>
    
    <% if (livre != null) { %>
    <form action="LivreServlet" method="post">
        <!-- Champ caché pour l'ID -->
        <input type="hidden" name="id" value="<%= livre.getId() %>" />

        <label for="titre">Titre :</label>
        <input type="text" id="titre" name="titre" value="<%= livre.getTitre() %>" required />

        <label for="auteur">Auteur :</label>
        <input type="text" id="auteur" name="auteur" value="<%= livre.getAuteur() %>" required />

        <label for="isbn">ISBN :</label>
        <input type="text" id="isbn" name="isbn" value="<%= livre.getIsbn() %>" required />

        <!-- Action spécifique -->
        <input type="hidden" name="action" value="modifier" />

        <input type="submit" value="Modifier">
    </form>
    <% } else { %>
    <p class="error-message">Erreur : Aucun livre à modifier.</p>
    <% } %>
</body>
</html>
