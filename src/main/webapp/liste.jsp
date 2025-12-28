<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Toutes les Commandes</title>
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
            background-color: #673AB7;
            color: white;
        }
        tr:hover {
            background-color: #f5f5f5;
        }
        .statut {
            padding: 5px 10px;
            border-radius: 12px;
            font-weight: bold;
            display: inline-block;
        }
        .statut-EN_COURS {
            background-color: #fff3cd;
            color: #856404;
        }
        .statut-VALIDEE {
            background-color: #d4edda;
            color: #155724;
        }
        .statut-EXPEDIEE {
            background-color: #d1ecf1;
            color: #0c5460;
        }
        .statut-LIVREE {
            background-color: #c3e6cb;
            color: #155724;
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
        .no-orders {
            padding: 20px;
            background-color: #fff3cd;
            border: 1px solid #ffeaa7;
            border-radius: 4px;
            color: #856404;
            text-align: center;
        }
    </style>
</head>
<body>
    <h1>📋 Historique des Commandes</h1>
    
    <!-- Messages de succès -->
    <c:if test="${not empty sessionScope.message}">
        <div class="message">
            ✅ ${sessionScope.message}
        </div>
        <c:remove var="message" scope="session"/>
    </c:if>
    
    <!-- Aucune commande -->
    <c:if test="${empty commandes}">
        <div class="no-orders">
            <h2>😕 Aucune commande trouvée</h2>
            <p>Commencez par ajouter des produits au panier !</p>
        </div>
    </c:if>
    
    <!-- Liste des commandes -->
    <c:if test="${not empty commandes}">
        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Date</th>
                    <th>Client</th>
                    <th>Statut</th>
                    <th>Total HT</th>
                    <th>Nombre d'articles</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach items="${commandes}" var="cmd">
                    <tr>
                        <td><strong>#${cmd.id}</strong></td>
                        <td>
                            <fmt:formatDate value="${cmd.date}" pattern="dd/MM/yyyy HH:mm"/>
                        </td>
                        <td>${cmd.client.nom} ${cmd.client.prenom}</td>
                        <td>
                            <span class="statut statut-${cmd.statut}">
                                ${cmd.statut}
                            </span>
                        </td>
                        <td><fmt:formatNumber value="${cmd.totalHT}" pattern="#,##0.00"/> €</td>
                        <td>
                            ${cmd.lignes.size()} 
                            <c:choose>
                                <c:when test="${cmd.lignes.size() > 1}">articles</c:when>
                                <c:otherwise>article</c:otherwise>
                            </c:choose>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
        
        <p style="color: #666; font-style: italic;">
            Total : ${commandes.size()} 
            <c:choose>
                <c:when test="${commandes.size() > 1}">commandes</c:when>
                <c:otherwise>commande</c:otherwise>
            </c:choose>
        </p>
    </c:if>
    
    <!-- Navigation -->
    <div class="nav-links">
        <a href="commandes?action=catalogue">⬅️ Retour au catalogue</a>
        <a href="commandes?action=panier">🛒 Voir le panier</a>
    </div>
</body>
</html>
