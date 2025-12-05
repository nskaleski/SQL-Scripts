/*
Author: Nick Skaleski
RDBMS: Microsoft SQL Server
Table Name: Superstore

The below queries show advanced SQL concepts
such as aggregate and windows functions

1.) Running Total
2.) Running Total with Partition
3.) SUM, COUNT, AVG
4.) Row Number
5.) Rank and Dense Rank
6.) NTILE
7.) LAG and LEAD
*/

-- 1.) Running Tota
SELECT Order_ID, Product_ID, quantity,
       SUM(quantity) OVER (ORDER BY Order_ID, Product_ID) AS running_total
FROM Superstore


-- 2.) Running Total with Partition
SELECT Segment, Order_ID, Product_ID, quantity,
       SUM(quantity) OVER (PARTITION BY Segment ORDER BY Order_ID, Product_ID)
         AS running_total
  FROM Superstore
  WHERE quantity < 4

-- 3.) SUM, COUNT, AVG
  SELECT Segment, Order_ID, Product_ID, quantity,
       SUM(quantity) OVER (PARTITION BY Segment ORDER BY Order_ID, Product_ID) AS running_total,
		COUNT(quantity) OVER (PARTITION BY Segment ORDER BY Order_ID, Product_ID) AS count_total,
		 AVG(quantity) OVER (PARTITION BY Segment ORDER BY Order_ID, Product_ID) AS running_avg
	FROM Superstore

-- 4.) ROW NUMBER
SELECT Segment,
       Order_ID,
       Quantity,
       ROW_NUMBER() OVER (ORDER BY Order_ID)AS row_number
  FROM Superstore
 WHERE Quantity < 4

 SELECT Segment,
       Order_ID,
       Quantity,
       ROW_NUMBER() OVER (PARTITION BY SEGMENT ORDER BY Order_ID)AS row_number
  FROM Superstore
 WHERE Quantity < 4

select Segment, MAX(row_number)
from max_row_num
GROUP BY Segment

-- 5.) RANK AND DENSE RANK

SELECT Sub_Category,
       Sales,
       RANK() OVER (PARTITION BY Sub_Category
                    ORDER BY Sales)
              AS rank
  FROM Superstore


  SELECT Sub_Category,
       Sales,
       DENSE_RANK() OVER (PARTITION BY Sub_Category
                    ORDER BY FORMAT(Sales,'C', 'en-us') DESC)
              AS rank
  FROM Superstore


-- 6.) NTILE

  SELECT Sub_Category,
       Sales,
       NTILE(4) OVER (PARTITION BY Sub_Category ORDER BY Sales) AS quartile,
       NTILE(5) OVER (PARTITION BY Sub_Category ORDER BY Sales) AS quintile2,
       NTILE(100) OVER (PARTITION BY Sub_Category ORDER BY Sales) AS percentile
  FROM Superstore
  Order BY Sub_Category, Sales

-- 7.) LAG AND LEAD

  SELECT Order_ID,
       Sales,
       LAG(Sales, 1) OVER
         (PARTITION BY Order_ID ORDER BY Sales) AS lag,
       LEAD(Sales, 1) OVER
         (PARTITION BY Order_ID ORDER BY Sales) AS lead
  FROM Superstore
 WHERE Sales < 100
 ORDER BY Sales DESC


 SELECT Order_ID,
       Sales,
       Sales -LAG(Sales, 1) OVER
         (PARTITION BY Order_ID ORDER BY Sales)
         AS difference
  FROM Superstore
  
  select top 10 *
  from Superstore