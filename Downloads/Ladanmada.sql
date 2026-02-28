-- messy_sales_data_cleaning
CREATE DATABASE MESSY_DATA;
USE MESSY_DATA;
SHOW DATABASES;
SELECT * FROM Messy_Data_Cleaning;
-- 1_Remove duplicates
--  1ANSWER_NO DUPLICATE
SET SQL_SAFE_UPDATES = 0;

-- 2 Standardize gender column
UPDATE  Messy_Data_Cleaning SET Gender = 'M' WHERE Gender = 'male';
-- 2 Standardize gender column
UPDATE  Messy_Data_Cleaning SET Gender = 'F' WHERE Gender = 'female';

-- 3 Standardize state names
SELECT LOWER(State) AS lower_case_name FROM Messy_Data_Cleaning;

-- 4  Convert dates to proper format
UPDATE Messy_Data_Cleaning SET Date = CASE 
WHEN Date LIKE '%-%'
THEN STR_TO_DATE(Date, '%d-%m-%Y')
WHEN LENGTH(Date) = 8
THEN STR_TO_DATE(Date, '%d/%m/%y')
ELSE STR_TO_DATE(Date, '%d/%m/%Y')
END;

-- 5 Fix negative quantities
UPDATE Messy_Data_Cleaning SET Total_Amount = ABS(Total_Amount)
WHERE Total_Amount < 0;

UPDATE Messy_Data_Cleaning SET Total_Amount = Quantity * `Unit Price`;

UPDATE Messy_Data_Cleaning  SET `Customer Name` = 'JOHN DOE'
WHERE `Customer Name` IS NULL;

UPDATE Messy_Data_Cleaning SET Age = '28' WHERE Age = 'twenty eight';

UPDATE Messy_Data_Cleaning SET Date = CASE 
WHEN Date LIKE '%-%'
THEN STR_TO_DATE(Date, '%d-%m-%Y')
WHEN LENGTH(Date) = 8
THEN STR_TO_DATE(Date, '%d/%m/%y')
ELSE STR_TO_DATE(Date, '%d/%m/%Y')
END;

ALTER TABLE Messy_Data_Cleaning MODIFY `Unit Price` DECIMAL(12,2),
MODIFY Total_Amount DECIMAL(12,2);
SELECT * FROM Messy_Data_Cleaning;

UPDATE Messy_Data_Cleaning SET `Customer Name` = 'UNKNOWN'
WHERE ORDER_ID=1004;






