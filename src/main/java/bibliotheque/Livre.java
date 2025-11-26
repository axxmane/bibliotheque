package bibliotheque;

public class Livre {
    private int id;
    private String titre;
    private String auteur;
    private String isbn;

    
    public Livre() {
    }

    public Livre(int id, String titre, String auteur, String isbn) {
        this.id = id;
        this.titre = titre;
        this.auteur = auteur;
        this.isbn = isbn;
    }

    
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getTitre() {
        return titre;
    }

    public void setTitre(String titre) {
        this.titre = titre;
    }

    public String getAuteur() {
        return auteur;
    }

    public void setAuteur(String auteur) {
        this.auteur = auteur;
    }

    public String getIsbn() {
        return isbn;
    }

    public void setIsbn(String isbn) {
        this.isbn = isbn;
    }

    
    public void ajouterLivre(String titre, String auteur, String isbn) {
        this.titre = titre;
        this.auteur = auteur;
        this.isbn = isbn;
        System.out.println("Livre ajouté : " + titre + " par " + auteur + " (ISBN : " + isbn + ")");
    }

    public void modifierLivre(String nouveauTitre, String nouvelAuteur, String nouvelIsbn) {
        this.titre = nouveauTitre;
        this.auteur = nouvelAuteur;
        this.isbn = nouvelIsbn;
        System.out.println("Livre modifié : nouveau titre=" + nouveauTitre + ", nouvel auteur=" + nouvelAuteur + ", nouvel ISBN=" + nouvelIsbn);
    }

    public void supprimerLivre() {
        System.out.println("Livre supprimé : " + titre + " par " + auteur + " (ISBN : " + isbn + ")");
        this.titre = null;
        this.auteur = null;
        this.isbn = null;
    }

    @Override
    public String toString() {
        return "Livre{" +
                "id=" + id +
                ", titre='" + titre + '\'' +
                ", auteur='" + auteur + '\'' +
                ", isbn='" + isbn + '\'' +
                '}';
    }
}
