<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Ajouter un Livre</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f7f7f7;
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }
        h1 {
            text-align: center;
            color: white;
        }
        form {
            background-color: #fff;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            width: 100%;
            max-width: 400px;
        }
        label {
            display: block;
            margin-bottom: 8px;
            font-weight: bold;
            color: #555;
        }
        input {
            width: 100%;
            padding: 10px;
            margin-bottom: 15px;
            border: 1px solid #ccc;
            border-radius: 5px;
            box-sizing: border-box;
            font-size: 14px;
        }
        button {
            width: 100%;
            padding: 10px;
            background-color: #4CAF50;
            color: white;
            border: none;
            border-radius: 5px;
            font-size: 16px;
            cursor: pointer;
        }
        button:hover {
            background-color: #45a049;
        }
        .container {
            background-image: url('https://thumbs.dreamstime.com/b/livres-de-relev%C3%A9-15549459.jpg'); 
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
        <h1>Ajouter un Livre</h1>
        <form action="LivreServlet" method="post">
            <input type="hidden" name="action" value="ajouter">
            <label for="titre">Titre :</label>
            <input type="text" id="titre" name="titre" placeholder="Entrez le titre du livre" required>
            
            <label for="auteur">Auteur :</label>
            <input type="text" id="auteur" name="auteur" placeholder="Entrez l'auteur du livre" required>
            
            <label for="isbn">ISBN :</label>
            <input type="text" id="isbn" name="isbn" placeholder="Entrez le numéro ISBN" required>
            
            <button type="submit">Ajouter le Livre</button>
            <a href="gererLivres.jsp">liste des livres</a>
            
        </form>
    </div>
</body>
</html>
