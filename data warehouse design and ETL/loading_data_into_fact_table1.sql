
INSERT INTO [Hotels_DWH].[dbo].[FactReviews]([score_rating])
SELECT  c.[Reviewer_Score]
FROM [Hotel_database ].[dbo].[reviews] as c

-- [review_id], 
-- c.[review_id],