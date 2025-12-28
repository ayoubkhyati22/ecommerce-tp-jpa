<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Catalogue Produits E-Commerce</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 20px;
            background-color: #f4f4f4;
        }
        h1 {
            color: #333;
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
        }
        th, td {
            padding: 12px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }
        th {
            background-color: #4CAF50;
            color: white;
        }
        tr:hover {
            background-color: #f5f5f5;
        }
        button {
            background-color: #4CAF50;
            color: white;
            padding: 8px 16px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }
        button:hover {
            background-color: #45a049;
        }
        input[type="number"] {
            width: 60px;
            padding: 4px;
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
    <h1>🛒 Catalogue Produits E-Commerce</h1>
    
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
    
    <!-- Navigation -->
    <div class="nav-links">
        <a href="commandes?action=panier">🛒 Voir le panier</a>
        <a href="commandes?action=liste">📋 Toutes les commandes</a>
    </div>
    
    <!-- Tableau des produits -->
    <table>
        <thead>
            <tr>
                <th>Référence</th>
                <th>Désignation</th>
                <th>Prix HT</th>
                <th>Stock</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach items="${produits}" var="p">
                <tr>
                    <td><strong>${p.reference}</strong></td>
                    <td>${p.designation}</td>
                    <td>${p.prixHT} €</td>
                    <td>
                        <c:choose>
                            <c:when test="${p.stock > 10}">
                                ✅ ${p.stock} unités
                            </c:when>
                            <c:when test="${p.stock > 0}">
                                ⚠️ ${p.stock} unités (stock faible)
                            </c:when>
                            <c:otherwise>
                                ❌ Rupture de stock
                            </c:otherwise>
                        </c:choose>
                    </td>
                    <td>
                        <c:if test="${p.stock > 0}">
                            <form action="commandes" method="post" style="display: inline;">
                                <input type="hidden" name="action" value="ajouter">
                                <input type="hidden" name="produitId" value="${p.id}">
                                Quantité : 
                                <input type="number" name="quantite" value="1" 
                                       min="1" max="${p.stock}" required>
                                <button type="submit">Ajouter au panier</button>
                            </form>
                        </c:if>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</body>
</html>
