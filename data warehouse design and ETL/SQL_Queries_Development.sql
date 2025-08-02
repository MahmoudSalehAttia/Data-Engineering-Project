USE [Hotel_database ]; 
GO
-- the following query to see a list of all tables:
SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE';

-- inspect the columns in those tables
SELECT COLUMN_NAME, DATA_TYPE, TABLE_NAME
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'reviews'; 

-- table with relevant columns
SELECT [Reviewer_Score], [review_date]
FROM [dbo].[reviews]; 

-- to see the NO. of feedbace submited by each review_id
SELECT [reviewer_id], COUNT(*) AS total_feedbacks
FROM [dbo].[reviews]
GROUP BY [reviewer_id]




