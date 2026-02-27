 /*********************************/
-- Création d'une table temporaire
/*********************************/
SELECT product_name FROM openfoodfacts WHERE food_groups LIKE '%cereals%' LIMIT ...;

DROP TABLE IF EXISTS tmp_extract CASCADE;

CREATE TEMP TABLE tmp_extract AS
SELECT
    
FROM openfoodfacts
WHERE
    countries_tags = 'en:united-states'
    AND food_groups LIKE '%cereals%'
    AND code IS NOT NULL
    AND nutriscore_grade IN ('a','b','c','d','e')
    AND data_quality_errors_tags IS NULL;

/*********************************/
-- 2.2 Extraction et nettoyage
/*********************************/
g