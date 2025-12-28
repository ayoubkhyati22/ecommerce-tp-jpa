package com.example.model;

import jakarta.persistence.*;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

@Entity
@Table(name = "commandes")
public class Commande {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @Column(name = "date_commande")
    private LocalDateTime date = LocalDateTime.now();
    
    @Enumerated(EnumType.STRING)
    private Statut statut = Statut.EN_COURS;
    
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "client_id")
    private Client client;
    
    @OneToMany(mappedBy = "commande", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<LigneCommande> lignes = new ArrayList<>();
    
    @Column(name = "total_ht")
    private double totalHT;
    
    // Constructeur
    public Commande() {}
    
    // Méthode utilitaire pour ajouter une ligne
    public void ajouterLigne(Produit p, int qte) {
        if (p.getStock() < qte) {
            throw new IllegalArgumentException("Stock insuffisant pour le produit: " + p.getDesignation());
        }
        LigneCommande ligne = new LigneCommande(p, qte);
        ligne.setCommande(this);
        lignes.add(ligne);
        recalculerTotal();
    }
    
    // Recalculer le total de la commande
    public void recalculerTotal() {
        totalHT = lignes.stream()
                .mapToDouble(l -> l.getPrixUnitaireHT() * l.getQuantite())
                .sum();
    }
    
    // Getters et setters
    public Long getId() { 
        return id; 
    }
    
    public void setId(Long id) {
        this.id = id;
    }
    
    public LocalDateTime getDate() {
        return date;
    }
    
    public void setDate(LocalDateTime date) {
        this.date = date;
    }
    
    public List<LigneCommande> getLignes() { 
        return lignes; 
    }
    
    public void setLignes(List<LigneCommande> lignes) {
        this.lignes = lignes;
    }
    
    public double getTotalHT() { 
        return totalHT; 
    }
    
    public void setTotalHT(double totalHT) {
        this.totalHT = totalHT;
    }
    
    public Statut getStatut() { 
        return statut; 
    }
    
    public void setStatut(Statut statut) { 
        this.statut = statut; 
    }
    
    public Client getClient() { 
        return client; 
    }
    
    public void setClient(Client client) { 
        this.client = client; 
    }
}
