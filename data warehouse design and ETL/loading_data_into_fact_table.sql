USE [Hotels_DWH];
GO 


INSERT INTO [Hotels_DWH].[dbo].[FactReviews]([city_id])
SELECT [city_id]
FROM [Hotel_database ].[dbo].[cities];



