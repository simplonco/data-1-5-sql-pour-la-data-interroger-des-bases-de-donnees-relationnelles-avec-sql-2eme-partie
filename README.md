---
title: "1.5 SQL pour la Data - Interroger des Bases de Données Relationnelles avec SQL (2ème partie)"
description: "Apprends à regrouper des données avec GROUP BY, à utiliser les fonctions d'agrégation et à filtrer les résultats agrégés avec HAVING."
show_toc: true
---

## Introduction

Dans cette ressource, tu vas développer des compétences en SQL avancé, essentielles pour l'analyse de données et la prise de décision dans un contexte professionnel.  
Tu apprendras à regrouper des données, à filtrer des résultats agrégés et à combiner des tables efficacement.

**Analogie simple** :  
Si les requêtes SQL de base sont comme des questions simples du type "Donne-moi tous les livres de fiction",  
les requêtes avancées sont comme "Dis-moi combien de livres de chaque genre ont été publiés par année, mais montre-moi seulement les genres qui ont plus de 5 publications, et inclus aussi le nom de l'éditeur pour chaque livre."
{:.alert-info}

Pour t'aider tout au long de ton apprentissage, voici quelques ressources utiles :

**Cheat Sheet SQL**

Cheat-Sheet à garder de côté, il te servira tout au long des ressources

[http://www.sql-tutorial.net/SQL-Cheat-Sheet.pdf](http://www.sql-tutorial.net/SQL-Cheat-Sheet.pdf)
{:.alert-info}

**sql.sh**

Site à mettre en favori pour consolider et approfondir tes connaissances

[https://sql.sh/](https://sql.sh/)
{:.alert-info}

## Objectifs

- ✅ Comprendre et utiliser `GROUP BY` pour agréger des données
- ✅ Appliquer des filtres sur les résultats agrégés avec `HAVING`
- ✅ Maîtriser les différents types de jointures pour combiner des tables
- ✅ Résoudre des problèmes métiers en utilisant des requêtes SQL avancées

## Pré-requis

Avoir validé la ressource suivante :

[Voir la ressource "1.4 SQL pour la Data - Interroger des Bases de Données avec SQL (1ère partie)"](https://simplonco.github.io/data-1-4-sql-pour-la-data-interroger-des-bases-de-donnees-avec-sql-1ere-partie/)

## Requêtes d’interrogation (Data Query Language - DQL) (suite)

Le Data Query Language (DQL) est un sous-ensemble du langage SQL (Structured Query Language) utilisé pour interroger et récupérer des données à partir d'une base de données.  
Contrairement aux autres sous-ensembles de SQL comme le Data Definition Language (DDL) et le Data Control Language (DCL), le DQL est spécifiquement conçu pour extraire des informations sans modifier la structure ou les données de la base.  
Mais lorsque tu travailles avec des données, il est souvent nécessaire de regrouper les résultats pour obtenir des informations agrégées. C'est là, que la clause GROUP BY entre en jeu.

## GROUP BY : Regrouper pour mieux analyser

La clause `GROUP BY` est un outil puissant qui te permet de regrouper des lignes partageant des caractéristiques communes et d'effectuer des calculs sur chaque groupe plutôt que sur des lignes individuelles.

**Analogie simple** :  
Imagine que tu aies un grand panier de fruits. Sans GROUP BY, tu regardes chaque fruit individuellement. Avec GROUP BY, tu sépares les fruits par type (pommes, oranges, bananes) et tu peux ensuite compter combien tu as de chaque type.
{:.alert-info}

**Syntaxe de base** :

```sql
SELECT 
   colonne1, 
   fonction_agrégation(colonne2)
FROM 
   table
GROUP BY 
   colonne1;
```

Exemple :

```sql
-- Compter le nombre de clients par nom de famille
SELECT
   lastname,
   COUNT(*) AS nb_customer
FROM
   customer
GROUP BY
   lastname;
```

![](images/group-by-nom-de-famille.png)

### Regroupement sur plusieurs colonnes

Tu peux regrouper sur plusieurs colonnes pour obtenir des analyses plus détaillées :

```sql
-- Compter les ventes par mois et par client
SELECT
   MONTH(sale_date) AS month,
   customer_id,
   COUNT(*) AS number_of_sales
FROM
   sale
GROUP BY
   MONTH(sale_date), customer_id
ORDER BY
   month, customer_id;
```

**Documentation complète sur GROUP BY**

[https://sql.sh/cours/group-by](https://sql.sh/cours/group-by)
{:.alert-info}

## Fonctions d'agrégation : Analyser des groupes de données

Les fonctions d'agrégation sont des outils essentiels qui permettent de réaliser des calculs sur des ensembles de lignes plutôt que sur des lignes individuelles.  
Elles sont souvent utilisées avec `GROUP BY` pour obtenir des informations synthétiques sur chaque groupe.

### COUNT() : Compter les enregistrements

La fonction `COUNT()` permet de compter le nombre de lignes dans un groupe.

**Syntaxe**

```sql
COUNT(*) -- Compte toutes les lignes
COUNT(colonne) -- Compte les lignes où la colonne n'est pas NULL
COUNT(DISTINCT colonne) -- Compte les valeurs uniques non NULL
```

Exemple :

```sql
-- simple COUNT
SELECT
   COUNT(*) AS nb_customer
FROM
   customer
```

![](images/count-clients.png)

Cette requête compte le nombre de clients dans la table `customer`.

### SUM() : Calculer des totaux

La fonction `SUM()` additionne les valeurs d'une colonne numérique.  
Exemple :

```sql
-- Calculer le total des produits vendus par vente
SELECT
   sale_id,
   SUM(quantity) AS total_items_sold
FROM
   sale_product
GROUP BY
   sale_id;
```

![](images/sum-produits-par-vente.png)

`SUM()` ne fonctionne qu'avec des colonnes numériques. Essayer de l'utiliser sur des chaînes de caractères ou des dates générera une erreur.
{:.alert-warning}

### AVG() : Calculer des moyennes

La fonction `AVG()` calcule la moyenne des valeurs d'une colonne numérique.

Exemple :

```sql
-- Calculer le prix moyen des produits
SELECT
    AVG(price) AS mean_price
FROM
   product;
```

![](images/avg-prix-moyen.png)

### MIN() et MAX() : Trouver les valeurs extrêmes

Les fonctions `MIN()` et `MAX()` permettent de trouver respectivement la valeur minimale et maximale d'une colonne.

Exemple :  
Imaginons que nous souhaitons trouver respectivement la valeur minimale et maximale de la colonne `price`.

```sql
-- Trouver le produit le moins cher et le plus cher
SELECT 
    MIN(price) AS cheapest_product,
    MAX(price) AS most_expensive_product
FROM 
    product;
```

![](images/min-max-prix.png)

Tu peux combiner ces fonctions d'agrégation avec `GROUP BY` pour obtenir des analyses très puissantes, comme le prix moyen des produits par catégorie, le montant total des ventes par jour, etc.
{:.alert-info}

### Autres fonctions utiles

SQL offre de nombreuses autres fonctions pour manipuler différents types de données :

#### Fonctions de chaînes de caractères

- `CONCAT()` : concatène des chaînes
- `UPPER()`, `LOWER()` : convertit en majuscules/minuscules
- `SUBSTRING()` : extrait une partie d'une chaîne
- `LENGTH()` : retourne la longueur d'une chaîne

Exemple :

```sql
-- Créer des noms complets pour les clients
SELECT 
   CONCAT(firstname, ' ', lastname) AS fullname 
FROM 
   customer;
```

![](images/concat-nom-complet.png)

#### Fonctions de date

- `YEAR()`, `MONTH()`, `DAY()` : extrait l'année/mois/jour
- `DATEDIFF()` : calcule la différence entre deux dates
- `DATE_FORMAT()` : formate une date
- `NOW()` : retourne la date et l'heure actuelles

Exemple :

```sql
-- Regrouper les ventes par mois
SELECT
   MONTH(sale_date) AS month,
   COUNT(*) AS sales_count
FROM
   sale
GROUP BY
   MONTH(sale_date)
ORDER BY
   month;
```

![](images/ventes-par-mois.png)

**IMPORTANT !** :  
N'oublie pas d'utiliser des alias avec AS pour rendre tes résultats plus lisibles, surtout lorsque tu utilises des fonctions d'agrégation.
{:.alert-warning}

## HAVING : Filtrer les groupes

La clause `HAVING` te permet de filtrer les résultats après le regroupement, contrairement à `WHERE` qui filtre avant le regroupement. C'est essentiel lorsque tu veux appliquer des conditions aux résultats agrégés.

**Syntaxe de base** :

```sql
SELECT 
   colonne1, 
   fonction_agrégation(colonne2)
FROM 
   table
GROUP BY 
   colonne1
HAVING 
   condition_sur_agrégation;
```

Exemple :

```sql
-- Trouver les noms de famille qui apparaissent plus d'une fois
SELECT
   lastname,
   COUNT(*) AS nb_count
FROM
   customer
GROUP BY
   lastname
HAVING
   nb_count > 1;
```

![](images/having-noms-en-double.png)

`WHERE` vs `HAVING`
{:.alert-warning}

Le `HAVING` a donc un fonctionnement très similaire à une clause `WHERE`, puisqu’il a également besoin d’une _condition_. Cependant, ces deux clauses sont **différentes** et ne sont **pas interchangeables**.
{:.alert-warning}

La différence fondamentale entre WHERE et HAVING :
{:.alert-warning}

- WHERE filtre les lignes AVANT le regroupement
- HAVING filtre les groupes APRÈS le regroupement
- HAVING peut utiliser des fonctions d'agrégation dans sa condition, WHERE ne le peut pas
{:.alert-warning}

**HAVING**

[https://sql.sh/cours/having](https://sql.sh/cours/having)
{:.alert-info}

## Quiz

{% capture quiz_data %}
[{"question": "Dans une requête SQL, quelle est la différence principale entre WHERE et HAVING ?", "options": ["WHERE filtre les lignes avant le regroupement, tandis que HAVING filtre les groupes après le regroupement", "WHERE et HAVING sont interchangeables et peuvent être utilisés dans n'importe quel ordre", "HAVING est utilisé uniquement avec les fonctions d'agrégation, tandis que WHERE ne peut pas être utilisé avec des fonctions d'agrégation"], "correct": 0}, {"question": "Quelle clause est utilisée pour regrouper des résultats selon des critères spécifiques ?", "options": ["SELECT", "GROUP BY", "HAVING"], "correct": 1}, {"question": "Quelle fonction d'agrégation utilise-t-on pour calculer la somme des valeurs d'une colonne numérique ?", "options": ["TOTAL()", "SUM()", "ADD()", "COUNT()"], "correct": 1}, {"question": "Quelle clause permet de filtrer les résultats après que le regroupement ait été effectué ?", "options": ["WHERE", "FILTER", "HAVING", "GROUP FILTER"], "correct": 2}, {"question": "Dans quel ordre doit-on écrire les clauses WHERE et GROUP BY dans une requête SQL ?", "options": ["WHERE puis GROUP BY", "GROUP BY puis WHERE", "L'ordre n'a pas d'importance", "On ne peut pas utiliser WHERE et GROUP BY dans la même requête"], "correct": 0}, {"question": "Peut-on utiliser plusieurs fonctions d'agrégation dans une même requête ?", "options": ["Oui, on peut utiliser autant de fonctions d'agrégation que nécessaire", "Non, une seule fonction d'agrégation est autorisée par requête", "Oui, mais seulement si elles s'appliquent à la même colonne", "Oui, mais uniquement MAX() et MIN() peuvent être combinées"], "correct": 0}, {"question": "Si tu veux compter uniquement les valeurs distinctes d'une colonne, quelle fonction utilises-tu ?", "options": ["COUNT()", "COUNT(DISTINCT colonne)", "DISTINCT_COUNT(colonne)", "COUNT_UNIQUE(colonne)"], "correct": 1}, {"question": "Laquelle de ces affirmations est vraie concernant la clause HAVING ?", "options": ["HAVING remplace GROUP BY pour regrouper les lignes", "HAVING doit toujours précéder WHERE dans une requête", "HAVING peut utiliser des fonctions d'agrégation dans sa condition", "HAVING ne peut filtrer que sur des colonnes numériques"], "correct": 2}, {"question": "Dans quel cas utiliseriez-vous la fonction d'agrégation AVG() plutôt que SUM() ?", "options": ["Quand la colonne contient des valeurs textuelles", "Quand vous voulez connaître la valeur typique d'un ensemble de données", "Quand vous voulez additionner les valeurs", "Quand vous devez compter le nombre de lignes"], "correct": 1}]
{% endcapture %}
{% include quiz.html data=quiz_data %}

## Challenge

Comme dans la ressource précédente, tu vas devoir construire tes instructions.

Voici donc les questions :

1. Écris une requête qui affiche le nom et le stock de tous les produits dont le prix est compris entre 100€ et 500€, triés par stock décroissant.
2. Écris une requête qui affiche tous les produits qui contiennent le mot "Radeon" dans leur nom et qui ont un stock inférieur à 50 unités.
3. Écris une requête qui affiche le nom du produit (avec l'alias "Nom_du_produit"), son prix (avec l'alias "Prix_unitaire") et le prix total en stock (avec l'alias "Valeur_totale_en_stock") pour les 10 produits ayant la plus grande valeur totale en stock.
4. Écris une requête qui affiche tous les produits des catégories "Périphériques" (category_id = 2) et "Appareils connectés" (category_id = 4) dont le prix est inférieur à 100€, triés d'abord par catégorie puis par prix croissant.
5. Affiche la moyenne des prix par catégorie et ne conserve que les catégories où cette moyenne est supérieure à 150€.
6. Affiche le nombre de produits différents par catégorie (et non la somme des stocks) et ne conserve que celles dont le nombre total de produits est inférieur à 20.

### Tester tes requêtes dans le navigateur

Tu peux écrire et exécuter tes requêtes ci-dessous : la base `sales_db` y est déjà chargée, avec ses tables `customer`, `category`, `product`, `sale` et `sale_product` et les données insérées dans la ressource 1.4.

Ce bac à sable utilise SQLite et non MySQL : certains résultats peuvent légèrement différer (ordre de tri, messages d'erreur, syntaxe acceptée). Tes requêtes de référence restent celles que tu exécutes sur ta base MySQL.
{:.alert-info}

{% capture db_schema %}{% include sales-db.sql %}{% endcapture %}

{% capture initial_query %}
SELECT * FROM product LIMIT 5;
{% endcapture %}

{% include sql-playground.html
  id="sql-challenge"
  schema=db_schema
  query=initial_query
%}

### Critères de réussite

* Toutes les questions sont résolues

---

[Voir la solution](solution){:.alert-info}
