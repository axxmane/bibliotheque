<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bienvenue à notre Bibliothèque</title>
    <style>
        
        body {
            font-family: 'Arial', sans-serif;
            margin: 0;
            padding: 0;
            height: 100vh;
            background-color: #f7f7f7;
            color: #333;
            display: flex;
            justify-content: center;
            align-items: center;
            text-align: center;
        }

        .container {
            background-image: url('https://img.freepik.com/photos-gratuite/grande-collection-livres-anciens-etageres-bois-generees-par-ia_188544-29739.jpg?semt=ais_hybrid'); 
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

        h1 {
            font-size: 3rem;
            margin-bottom: 20px;
        }

        .description {
            font-size: 1.2rem;
            max-width: 600px;
            margin: 20px auto;
            padding: 10px;
            background-color: rgba(0, 0, 0, 0.5);
            border-radius: 10px;
        }

        .address {
            font-size: 1rem;
            margin: 10px 0;
            background-color: rgba(0, 0, 0, 0.6);
            padding: 10px;
            border-radius: 5px;
        }

        .social-links {
            margin: 20px 0;
        }

        .social-links a {
            text-decoration: none;
            color: white;
            margin: 0 10px;
            font-size: 1.5rem;
        }

        .login-button {
            padding: 10px 20px;
            font-size: 1rem;
            background-color: #3498db;
            border: none;
            border-radius: 5px;
            color: white;
            cursor: pointer;
            text-transform: uppercase;
            transition: background-color 0.3s;
        }

        .login-button:hover {
            background-color: #2980b9;
        }

        /* Responsiveness */
        @media (max-width: 768px) {
            h1 {
                font-size: 2.5rem;
            }

            .description {
                font-size: 1rem;
            }

            .address {
                font-size: 0.9rem;
            }

            .login-button {
                font-size: 0.9rem;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Bienvenue à notre Bibliothèque</h1>

        
        <div class="description">
            <p>Notre bibliothèque est un lieu de calme et de savoir, offrant une vaste collection de livres dans tous les domaines. Que vous soyez passionné par la littérature, la science, ou l'histoire, vous trouverez des ouvrages qui éveilleront votre curiosité. Venez découvrir un monde de connaissances à travers nos étagères remplies de trésors.</p>
        </div>

        
        <div class="address">
            <p><strong>Adresse :</strong> 123 Rue el barnoussi, 65985 Oujda, Maroc</p>
        </div>

       
        <div class="social-links">
            <a href="#" target="_blank">Facebook</a>
            <a href="#" target="_blank">Twitter</a>
            <a href="#" target="_blank">Instagram</a>
            <a href="#" target="_blank">LinkedIn</a>
        </div>

        
        <a href="login.jsp">
            <button class="login-button">Se connecter</button>
        </a>
    </div>
</body>
</html>
