-- Analyse des ventes et des stocks d'un supermarché
-- Table : produits (données nettoyées dans le notebook)
-- Dialecte : SQLite

-- 1. Produits les plus vendus
SELECT Product_Name,
       COUNT(*) AS nb_lignes,
       SUM(Sales_Volume) AS total_vendu,
       ROUND(AVG(Sales_Volume), 1) AS moyenne_vendue,
       ROUND(1.0 * SUM(Stock_Quantity) / SUM(Sales_Volume), 2) AS ratio
FROM produits
GROUP BY Product_Name
ORDER BY total_vendu DESC
LIMIT 10;

-- 2. Produits qui restent en stock
SELECT Product_Name,
       SUM(Stock_Quantity) AS total_stock,
       SUM(Sales_Volume) AS total_vendu,
       ROUND(1.0 * SUM(Stock_Quantity) / SUM(Sales_Volume), 2) AS ratio
FROM produits
GROUP BY Product_Name
ORDER BY ratio DESC
LIMIT 10;

-- 3. Produits au stock le plus bas par rapport aux ventes
SELECT Product_Name,
       SUM(Stock_Quantity) AS total_stock,
       SUM(Sales_Volume) AS total_vendu,
       ROUND(1.0 * SUM(Stock_Quantity) / SUM(Sales_Volume), 2) AS ratio
FROM produits
GROUP BY Product_Name
ORDER BY ratio ASC
LIMIT 10;

-- 4. Réapprovisionnements les plus urgents
SELECT Product_Name, Category, Stock_Quantity, Reorder_Level,
       Reorder_Level - Stock_Quantity AS manque,
       Reorder_Quantity
FROM produits
WHERE A_Commander = 1
ORDER BY manque DESC
LIMIT 10;

-- 5. Réapprovisionnement par catégorie
SELECT Category,
       COUNT(*) AS nb_lignes,
       SUM(A_Commander) AS a_commander,
       ROUND(100.0 * SUM(A_Commander) / COUNT(*), 1) AS pourcentage
FROM produits
GROUP BY Category
ORDER BY pourcentage DESC;
