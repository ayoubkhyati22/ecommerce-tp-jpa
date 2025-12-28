package com.example.servlet;

import com.example.ejb.CommandeService;
import com.example.model.*;
import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/commandes")
public class CommandeServlet extends HttpServlet {
    
    @EJB
    private CommandeService service;
    
    private static final String SESSION_COMMANDE = "commandeEnCours";
    
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        String action = req.getParameter("action");
        
        if ("catalogue".equals(action) || action == null) {
            // Créer les produits initiaux si nécessaire
            service.creerProduitsInitiaux();
            
            // Afficher le catalogue
            req.setAttribute("produits", service.listerProduits());
            req.getRequestDispatcher("/index.jsp").forward(req, resp);
            
        } else if ("panier".equals(action)) {
            // Afficher le panier
            Commande cmd = getCommandeSession(req);
            cmd = service.mergerCommande(cmd); // Recharger depuis la base
            req.setAttribute("commande", cmd);
            req.getRequestDispatcher("/panier.jsp").forward(req, resp);
            
        } else if ("liste".equals(action)) {
            // Afficher toutes les commandes
            req.setAttribute("commandes", service.listerToutesCommandes());
            req.getRequestDispatcher("/liste.jsp").forward(req, resp);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        String action = req.getParameter("action");
        Commande cmd = getCommandeSession(req);
        
        if ("ajouter".equals(action)) {
            // Ajouter un produit au panier
            try {
                Long produitId = Long.parseLong(req.getParameter("produitId"));
                int qte = Integer.parseInt(req.getParameter("quantite"));
                
                Produit p = service.trouverProduit(produitId);
                
                if (p != null) {
                    service.ajouterLigne(cmd, p, qte);
                    req.getSession().setAttribute("message", 
                        "Produit ajouté au panier avec succès !");
                } else {
                    req.getSession().setAttribute("erreur", 
                        "Produit introuvable !");
                }
            } catch (IllegalArgumentException e) {
                req.getSession().setAttribute("erreur", e.getMessage());
            } catch (Exception e) {
                req.getSession().setAttribute("erreur", 
                    "Erreur lors de l'ajout au panier : " + e.getMessage());
            }
            
            resp.sendRedirect("commandes?action=catalogue");
            
        } else if ("valider".equals(action)) {
            // Valider la commande
            try {
                service.validerCommande(cmd);
                req.getSession().removeAttribute(SESSION_COMMANDE);
                req.getSession().setAttribute("message", 
                    "Commande validée avec succès ! Total : " + 
                    String.format("%.2f", cmd.getTotalHT()) + " €");
                resp.sendRedirect("commandes?action=liste");
            } catch (Exception e) {
                req.getSession().setAttribute("erreur", 
                    "Erreur lors de la validation : " + e.getMessage());
                resp.sendRedirect("commandes?action=panier");
            }
        }
    }
    
    /**
     * Récupérer ou créer la commande en cours dans la session
     */
    private Commande getCommandeSession(HttpServletRequest req) {
        HttpSession session = req.getSession();
        Commande cmd = (Commande) session.getAttribute(SESSION_COMMANDE);
        
        if (cmd == null) {
            // Créer un nouveau client (dans un vrai système, il serait connecté)
            Client client = new Client("Alami", "I", "i.Alami@email.com");
            service.getEntityManager().persist(client);
            
            // Créer une nouvelle commande
            cmd = service.creerCommande(client);
            session.setAttribute(SESSION_COMMANDE, cmd);
        }
        
        return cmd;
    }
}
