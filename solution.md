---
title: "1.5 SQL pour la Data - Interroger des Bases de Données Relationnelles avec SQL (2ème partie) - Solution"
description: "Apprends à regrouper des données avec GROUP BY, à utiliser les fonctions d'agrégation et à filtrer les résultats agrégés avec HAVING."
show_toc: true
parent: "1.5 SQL pour la Data - Interroger des Bases de Données Relationnelles avec SQL (2ème partie)"
---

Chaque requête ci-dessous s'exécute directement dans la page, sur la base `sales_db` : clique sur **▶ Exécuter** pour voir son résultat, ou modifie-la pour comparer avec ta propre solution. Ce bac à sable utilise SQLite et non MySQL : certains résultats peuvent légèrement différer.
{:.alert-info}

{% capture db_schema %}{% include sales-db.sql %}{% endcapture %}

Voici une solution pour chaque question du challenge. Ce n'est pas la seule possible : si ta requête produit le même résultat, elle est tout aussi valable !

## Question 1

> Écris une requête qui affiche le nom et le stock de tous les produits dont le prix est compris entre 100€ et 500€, triés par stock décroissant.

{% capture solution_1 %}
-- Réponse 1
SELECT 
   product_name AS Produit, 
   stock
FROM 
   product
WHERE 
   price BETWEEN 100 AND 500
ORDER BY 
   stock DESC;
{% endcapture %}

{% include sql-playground.html
  id="sql-solution-1"
  schema=db_schema
  query=solution_1
%}

`BETWEEN` inclut les bornes : un produit à 100€ ou à 500€ fait partie du résultat.

## Question 2

> Écris une requête qui affiche tous les produits qui contiennent le mot "Radeon" dans leur nom et qui ont un stock inférieur à 50 unités.

{% capture solution_2 %}
-- Réponse 2
SELECT 
   *
FROM 
   product
WHERE 
   product_name LIKE '%Radeon%' 
   AND stock < 50;
{% endcapture %}

{% include sql-playground.html
  id="sql-solution-2"
  schema=db_schema
  query=solution_2
%}

## Question 3

> Écris une requête qui affiche le nom du produit (avec l'alias "Nom_du_produit"), son prix (avec l'alias "Prix_unitaire") et le prix total en stock (avec l'alias "Valeur_totale_en_stock") pour les 10 produits ayant la plus grande valeur totale en stock.

{% capture solution_3 %}
-- Réponse 3
SELECT 
   product_name AS "Nom_du_produit", 
   price AS "Prix_unitaire", 
   (price * stock) AS "Valeur_totale_en_stock"
FROM 
   product
ORDER BY 
   Valeur_totale_en_stock DESC
LIMIT 10;
{% endcapture %}

{% include sql-playground.html
  id="sql-solution-3"
  schema=db_schema
  query=solution_3
%}

## Question 4

> Écris une requête qui affiche tous les produits des catégories "Périphériques" (category_id = 2) et "Appareils connectés" (category_id = 4) dont le prix est inférieur à 100€, triés d'abord par catégorie puis par prix croissant.

{% capture solution_4 %}
-- Réponse 4
SELECT 
   *
FROM 
   product
WHERE 
   (category_id = 2 OR category_id = 4) 
   AND price < 100
ORDER BY 
   category_id ASC, 
   price ASC;
{% endcapture %}

{% include sql-playground.html
  id="sql-solution-4"
  schema=db_schema
  query=solution_4
%}

Les parenthèses autour du `OR` sont indispensables : sans elles, `AND` serait évalué en premier et la condition sur le prix ne s'appliquerait qu'à la catégorie 4.

## Question 5

> Affiche la moyenne des prix par catégorie et ne conserve que les catégories où cette moyenne est supérieure à 150€.

{% capture solution_5 %}
-- Réponse 5
SELECT 
   category_id, 
   AVG(price) AS Moyenne_prix
FROM 
   product
GROUP BY 
   category_id
HAVING 
   AVG(price) > 150;
{% endcapture %}

{% include sql-playground.html
  id="sql-solution-5"
  schema=db_schema
  query=solution_5
%}

## Question 6

> Affiche le nombre de produits différents par catégorie (et non la somme des stocks) et ne conserve que celles dont le nombre total de produits est inférieur à 20.

{% capture solution_6 %}
-- Réponse 6
SELECT 
   category_id, 
   COUNT(*) AS Nombre_de_produits
FROM 
   product
GROUP BY 
   category_id
HAVING 
   COUNT(*) < 20;
{% endcapture %}

{% include sql-playground.html
  id="sql-solution-6"
  schema=db_schema
  query=solution_6
%}

La condition porte sur un résultat agrégé (`COUNT(*)`) : elle se place donc dans `HAVING`, pas dans `WHERE`.
