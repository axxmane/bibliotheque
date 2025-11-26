<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, bibliotheque.Livre, bibliotheque.LivreDAO" %>
<%
    
    LivreDAO livreDAO = new LivreDAO();
    List<Livre> listeLivres = livreDAO.getAllLivres(); 
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Gérer les Livres</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f7f7f7;
            margin: 0;
            padding: 0;
            display: flex;
            flex-direction: column;
            align-items: center;
            padding: 20px;
        }
        h1 {
            color: #333;
        }
        table {
            width: 90%;
            border-collapse: collapse;
            margin: 20px 0;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            background-color: #fff;
        }
        th, td {
            border: 1px solid #ddd;
            padding: 12px;
            text-align: left;
            color : black;
        }
        th {
            background-color: #4CAF50;
            color: black;
        }
        tr:nth-child(even) {
            background-color: #f9f9f9;
        }
        tr:hover {
            background-color: #f1f1f1;
        }
        button {
            background-color: #4CAF50;
            color: white;
            border: none;
            padding: 8px 12px;
            margin: 2px;
            border-radius: 5px;
            cursor: pointer;
        }
        button:hover {
            background-color: #45a049;
        }
        form {
            display: inline;
        }
        h1{color : #4CAF50;
        text-size : 20px;
        }
        .container {
            background-image: url('https://static.vecteezy.com/ti/photos-gratuite/t1/44280984-empiler-de-livres-sur-une-marron-contexte-concept-pour-monde-livre-journee-photo.jpg'); 
            background-size: cover;
            background-position: center;
            height: 100%;
            width: 100%;
            display: flex;
            justify-content: center;
            align-items: center;
            flex-direction: column;
            color: white;
            text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.5);
            padding: 20px;
        }
    </style>
</head>
<body>
<div class="container">
    <h1>Gérer les Livres</h1>
    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Titre</th>
                <th>Auteur</th>
                <th>ISBN</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
            <%
                for (Livre livre : listeLivres) {
            %>
            <tr>
                <td><%= livre.getId() %></td>
                <td><%= livre.getTitre() %></td>
                <td><%= livre.getAuteur() %></td>
                <td><%= livre.getIsbn() %></td>
                <td>
                    <form action="modifierLivre.jsp" method="post">
                        <input type="hidden" name="action" value="modifier">
                        <input type="hidden" name="id" value="<%= livre.getId() %>">
                        <button type="submit">Modifier</button>
                    </form>
                    <form action="LivreServlet" method="post">
                        <input type="hidden" name="action" value="supprimer">
                        <input type="hidden" name="id" value="<%= livre.getId() %>">
                        <button type="submit">Supprimer</button>
                        
                        
                    </form>
                </td>
            </tr>
            <%
                }
            %>
        </tbody>
    </table>
    </div>
</body>
</html>
