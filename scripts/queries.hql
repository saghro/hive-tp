-- ========================================
-- TP Hive - Requêtes Complètes
-- ========================================

-- 1. Création Base de Données
CREATE DATABASE IF NOT EXISTS db_employes;
USE db_employes;

SHOW DATABASES;

-- 2. Table Employes
CREATE TABLE IF NOT EXISTS employes (
    emp_id INT,
    nom STRING,
    age INT,
    departement STRING,
    salaire FLOAT
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ','
STORED AS TEXTFILE;

-- Charger données
LOAD DATA LOCAL INPATH '/data/employes.csv' 
OVERWRITE INTO TABLE employes;

-- Vérifications
SELECT COUNT(*) AS nb_employes FROM employes;
SELECT * FROM employes LIMIT 5;

-- 3. Analyses
SELECT '=== Salaire moyen par département ===' AS titre;
SELECT departement, ROUND(AVG(salaire), 2) AS salaire_moyen
FROM employes
GROUP BY departement
ORDER BY salaire_moyen DESC;

SELECT '=== Top 3 salaires ===' AS titre;
SELECT nom, departement, salaire
FROM employes
ORDER BY salaire DESC
LIMIT 3;

SELECT '=== Employés IT ===' AS titre;
SELECT nom, age, salaire
FROM employes
WHERE departement = 'IT'
ORDER BY salaire DESC;
