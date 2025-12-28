package com.example.ejb;

import com.example.model.*;
import jakarta.ejb.Stateless;
import jakarta.persistence.*;
import java.util.List;

@Stateless
public class CommandeService {
    
    @PersistenceContext(unitName = "ecommercePU")
    private EntityManager em;
    
    /**
     * Créer des produits initiaux si la base est vide
     */
    public void creerProduitsInitiaux() {
        List<Integer> result = em.createQuery("SELECT 1 FROM Produit", Integer.class)
                                  .setMaxResults(1)
                                  .getResultList();
        
        if (result.isEmpty()) {
            em.persist(new Produit("LAP001", "Laptop Gamer RTX 4070", 1499.99));
            em.persist(new Produit("SOUR01", "Souris Gaming RGB", 79.99));
            em.persist(new Produit("CLAV01", "Clavier Mécanique RGB", 129.99));
            em.persist(new Produit("ECRAN1", "Écran 27\" 144Hz", 349.99));
            em.persist(new Produit("CASQ01", "Casque Gaming Surround", 189.99));
        }
    }
    
    /**
     * Lister tous les produits disponibles en stock
     */
    public List<Produit> listerProduits() {
        return em.createQuery("SELECT p FROM Produit p WHERE p.stock > 0", Produit.class)
                 .getResultList();
    }
    
    /**
     * Trouver un produit par son ID
     */
    public Produit trouverProduit(Long id) {
        return em.find(Produit.class, id);
    }
    
    /**
     * Créer une nouvelle commande pour un client
     */
    public Commande creerCommande(Client client) {
        Commande cmd = new Commande();
        cmd.setClient(client);
        em.persist(cmd);
        return cmd;
    }
    
    /**
     * Ajouter une ligne à une commande existante
     */
    public void ajouterLigne(Commande cmd, Produit p, int qte) {
        // Vérifier le stock avant d'ajouter
        if (p.getStock() < qte) {
            throw new IllegalArgumentException("Stock insuffisant pour " + p.getDesignation());
        }
        
        // Ajouter la ligne à la commande
        cmd.ajouterLigne(p, qte);
        
        // Décrémenter le stock du produit
        p.setStock(p.getStock() - qte);
    }
    
    /**
     * Valider une commande (changer son statut à VALIDEE)
     */
    public void validerCommande(Commande cmd) {
        cmd.setStatut(Statut.VALIDEE);
        cmd.recalculerTotal();
    }
    
    /**
     * Lister toutes les commandes (historique)
     */
    public List<Commande> listerToutesCommandes() {
        return em.createQuery("SELECT c FROM Commande c ORDER BY c.date DESC", Commande.class)
                 .getResultList();
    }
    
    /**
     * Trouver une commande par son ID
     */
    public Commande trouverCommande(Long id) {
        return em.find(Commande.class, id);
    }
    
    /**
     * Merger une commande (pour les mises à jour)
     */
    public Commande mergerCommande(Commande cmd) {
        return em.merge(cmd);
    }
    
    /**
     * Exposer l'EntityManager pour les besoins du Servlet
     */
    public EntityManager getEntityManager() {
        return em;
    }
}
