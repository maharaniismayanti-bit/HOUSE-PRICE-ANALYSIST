create database house_price_analytics;
use house_price_analytics;

create table house_price(
Id int,
Overall_Qual int,
GrLiv_Area int,
Garage_Cars int,
Total_BsmtSF int,
Year_Built int,	
Full_Bath int,	
Bedroom_AbvGr int,
Lot_Area int,
Sale_Price int
);

LOAD DATA INFILE "D:/PORTOFOLIO/RAW DATA (KAGGLE)/house_prices_practice.csv"
INTO TABLE house_price
FIELDS TERMINATED BY ","
LINES TERMINATED BY "\n"
IGNORE 1 ROWS;

ALTER TABLE house_price
MODIFY Sale_Price DECIMAL(15,2);

SELECT * FROM house_price
LIMIT 20;

-- Berapa luas tanah dan rata-rata total luas bangunan berdasarkan harga jual tertinggi?
SELECT Lot_Area,
AVG(Total_Building_Area) AS AVG_Building_Area,
MAX(Sale_Price) AS High_Sale_Price
FROM house_price
GROUP BY Lot_Area
ORDER BY High_Sale_Price DESC
LIMIT 5;

-- Menghitung keseluruhan luas bangunan
ALTER TABLE house_price
ADD COLUMN Total_Building_Area INT;

UPDATE house_price
SET Total_Building_Area = GrLiv_Area + Total_BsmtSF;

-- Nilai kualitas keseluruhan bangunan terendah, rata-rata luas bangunan dan rata-rata harga jual
SELECT DISTINCT Overall_Qual,
COUNT(*) AS Total_Units,
AVG(Total_Building_Area) AS AVG_Building_Area,
AVG(Sale_Price) AS AVG_Sale_Prices
FROM house_price
GROUP BY Overall_Qual
ORDER BY Overall_Qual ASC
LIMIT 5;

-- Berapa rata-rata harga jual berdasarkan kategori usia rumah?
SELECT 
    CASE 
        WHEN (2026 - Year_Built) <= 5 THEN '0-5th (Sangat Baru)'
        WHEN (2026 - Year_Built) <= 20 THEN '6-20th (Modern)'
        WHEN (2026 - Year_Built) <= 50 THEN '21-50th (Lama)'
        ELSE ' >50 thn (Klasik)'
    END AS House_Age_Category,
    AVG(Sale_Price) AS AVG_Sale_Prices,
    COUNT(*) AS Total_Units
FROM house_price
GROUP BY House_Age_Category
ORDER BY AVG_Sale_Prices DESC;











