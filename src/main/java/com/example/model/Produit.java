package com.example.model;

import jakarta.persistence.*;

@Entity
@Table(name = "produits")
public class Produit {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @Column(nullable = false, unique = true)
    private String reference;
    
    @Column(nullable = false)
    private String designation;
    
    @Column(nullable = false)
    private double prixHT;
    
    private int stock = 100; // stock initial
    
    // Constructeurs
    public Produit() {}
    
    public Produit(String reference, String designation, double prixHT) {
        this.reference = reference;
        this.designation = designation;
        this.prixHT = prixHT;
    }
    
    // Getters et setters
    public Long getId() { 
        return id; 
    }
    
    public void setId(Long id) {
        this.id = id;
    }
    
    public String getReference() { 
        return reference; 
    }
    
    public void setReference(String reference) {
        this.reference = reference;
    }
    
    public String getDesignation() { 
        return designation; 
    }
    
    public void setDesignation(String designation) {
        this.designation = designation;
    }
    
    public double getPrixHT() { 
        return prixHT; 
    }
    
    public void setPrixHT(double prixHT) {
        this.prixHT = prixHT;
    }
    
    public int getStock() { 
        return stock; 
    }
    
    public void setStock(int stock) { 
        this.stock = stock; 
    }
}
