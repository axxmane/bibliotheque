package bibliotheque;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.List;

@WebServlet("/LivreServlet")
public class LivreServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.getWriter().println("Utilisez POST pour interagir avec cette servlet.");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        if ("connexionAdmin".equals(action)) {
            connexionAdmin(request, response);
        } else if ("ajouter".equals(action)) {
            ajouterLivre(request, response);
        } else if ("modifier".equals(action)) {
            modifierLivre(request, response);
        } else if ("supprimer".equals(action)) {
            supprimerLivre(request, response);
        } else if ("lister".equals(action)) {
            listerLivres(request, response);
        } else {
            response.getWriter().write("Action inconnue.");
        }
    }
    private void connexionAdmin(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        if (username == null || password == null || username.isEmpty() || password.isEmpty()) {
            request.setAttribute("messageErreur", "Veuillez remplir tous les champs.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }

        LivreDAO livreDAO = new LivreDAO();
        boolean isAdminValid = livreDAO.verifierAdmin(username, password);

        if (isAdminValid) {
            
            response.sendRedirect("AjouterLivre.jsp");
        } else {
            
            request.setAttribute("messageErreur", "Nom d'utilisateur ou mot de passe incorrect.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }


    private void ajouterLivre(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        String titre = request.getParameter("titre");
        String auteur = request.getParameter("auteur");
        String isbn = request.getParameter("isbn");

        Livre livre = new Livre(0, titre, auteur, isbn);
        LivreDAO livreDAO = new LivreDAO();

        boolean success = livreDAO.ajouterLivre(livre);

        if (success) {
            response.sendRedirect("gererLivres.jsp");
        } else {
            response.getWriter().write("Erreur lors de l'ajout du livre.");
        }
    }

    private void modifierLivre(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            String titre = request.getParameter("titre");
            String auteur = request.getParameter("auteur");
            String isbn = request.getParameter("isbn");

            Livre livre = new Livre(id, titre, auteur, isbn);
            LivreDAO livreDAO = new LivreDAO();
            livreDAO.modifierLivre(livre);

            response.sendRedirect("gererLivres.jsp");
        } catch (NumberFormatException e) {
            response.getWriter().write("ID invalide.");
        }
    }

    private void supprimerLivre(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            LivreDAO livreDAO = new LivreDAO();
            livreDAO.supprimerLivre(id);

            response.sendRedirect("gererLivres.jsp");
        } catch (NumberFormatException e) {
            response.getWriter().write("ID invalide.");
        }
    }

    private void listerLivres(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        LivreDAO livreDAO = new LivreDAO();
        List<Livre> livres = livreDAO.getAllLivres();

        
        response.setContentType("text/html");
        StringBuilder html = new StringBuilder("<html><body>");
        html.append("<h1>Liste des Livres</h1><ul>");
        for (Livre livre : livres) {
            html.append("<li>")
                .append("ID: ").append(livre.getId()).append(", ")
                .append("Titre: ").append(livre.getTitre()).append(", ")
                .append("Auteur: ").append(livre.getAuteur()).append(", ")
                .append("ISBN: ").append(livre.getIsbn())
                .append("</li>");
        }
        html.append("</ul></body></html>");
        response.getWriter().write(html.toString());
    }
}
