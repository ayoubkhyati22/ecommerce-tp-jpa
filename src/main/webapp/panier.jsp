<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Votre Panier</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 20px;
            background-color: #f4f4f4;
        }
        h1 {
            color: #333;
        }
        .empty-cart {
            padding: 20px;
            background-color: #fff3cd;
            border: 1px solid #ffeaa7;
            border-radius: 4px;
            color: #856404;
            text-align: center;
        }
        .message {
            padding: 10px;
            margin: 10px 0;
            background-color: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
            border-radius: 4px;
        }
        .erreur {
            padding: 10px;
            margin: 10px 0;
            background-color: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
            border-radius: 4px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            background-color: white;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
            margin: 20px 0;
        }
        th, td {
            padding: 12px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }
        th {
            background-color: #FF9800;
            color: white;
        }
        tr:hover {
            background-color: #f5f5f5;
        }
        .total-row {
            background-color: #fff3cd;
            font-weight: bold;
            font-size: 1.2em;
        }
        .validate-btn {
            background-color: #28a745;
            color: white;
            padding: 15px 30px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 1.1em;
            font-weight: bold;
        }
        .validate-btn:hover {
            background-color: #218838;
        }
        .nav-links {
            margin: 20px 0;
        }
        .nav-links a {
            margin-right: 15px;
            padding: 10px 20px;
            background-color: #2196F3;
            color: white;
            text-decoration: none;
            border-radius: 4px;
        }
        .nav-links a:hover {
            background-color: #0b7dda;
        }
    </style>
</head>
<body>
    <h1>🛒 Votre Panier</h1>
    
    <!-- Messages de succès ou d'erreur -->
    <c:if test="${not empty sessionScope.message}">
        <div class="message">
            ${sessionScope.message}
        </div>
        <c:remove var="message" scope="session"/>
    </c:if>
    
    <c:if test="${not empty sessionScope.erreur}">
        <div class="erreur">
            ❌ ${sessionScope.erreur}
        </div>
        <c:remove var="erreur" scope="session"/>
    </c:if>
    
    <!-- Panier vide -->
    <c:if test="${empty commande.lignes}">
        <div class="empty-cart">
            <h2>😕 Votre panier est vide</h2>
            <p>Ajoutez des produits depuis le catalogue pour commencer vos achats !</p>
        </div>
    </c:if>
    
    <!-- Contenu du panier -->
    <c:if test="${not empty commande.lignes}">
        <table>
            <thead>
                <tr>
                    <th>Produit</th>
                    <th>Référence</th>
                    <th>Quantité</th>
                    <th>Prix unitaire HT</th>
                    <th>Sous-total HT</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach items="${commande.lignes}" var="l">
                    <tr>
                        <td><strong>${l.produit.designation}</strong></td>
                        <td>${l.produit.reference}</td>
                        <td>${l.quantite}</td>
                        <td><fmt:formatNumber value="${l.prixUnitaireHT}" pattern="#,##0.00"/> €</td>
                        <td><fmt:formatNumber value="${l.prixUnitaireHT * l.quantite}" pattern="#,##0.00"/> €</td>
                    </tr>
                </c:forEach>
                <tr class="total-row">
                    <td colspan="4" style="text-align: right;">💰 TOTAL HT :</td>
                    <td><fmt:formatNumber value="${commande.totalHT}" pattern="#,##0.00"/> €</td>
                </tr>
            </tbody>
        </table>
        
        <!-- Bouton de validation -->
        <form action="commandes" method="post">
            <input type="hidden" name="action" value="valider">
            <button type="submit" class="validate-btn">
                ✅ Valider la commande
            </button>
        </form>
    </c:if>
    
    <!-- Navigation -->
    <div class="nav-links">
        <a href="commandes?action=catalogue">⬅️ Retour au catalogue</a>
        <a href="commandes?action=liste">📋 Voir toutes les commandes</a>
    </div>
</body>
</html>
