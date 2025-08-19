---------------------------- INSIGHTS GENERATION --------------------------------------------

SELECT * FROM Stock_On_Hand_By_Product

SELECT *
FROM Stock_On_Hand_By_Product
WHERE Arrival_Date < GETDATE();
 
-------------------------------------------------------

SELECT [Warehouse_Name], SUM(Total_Qty) AS Total_QTY
From Stock_On_Hand_By_Product
Group BY Warehouse_Name
Order By Total_QTY

-------------------------------------------------------

Select Category, SUM(Reserved) AS TotalReserved
From Stock_On_Hand_By_Product 
Group by Category

--------------------------------------------------------

SELECT FORMAT([Arrival_Date], 'yyyy-MM') AS Month, COUNT(*) AS Arrivals
FROM Stock_On_Hand_By_Product
GROUP BY FORMAT([Arrival_Date], 'yyyy-MM')

---------------------------------------------------------

SELECT * FROM Stock_On_Hand_By_Product
WHERE Available = 0

---------------------------------------------------------

SELECT * FROM Receipts_Detail

----------------------------------------------------------

SELECT [MFG_P/N], SUM(Units) AS Total_Units
From Receipts_Detail
Group By [MFG_P/N]
ORDER By Total_Units DESC;

----------------------------------------------------------

SELECT [Product_Category], SUM(Units) AS Total_Units
FROM Receipts_Detail
Group By [Product_Category]
Order By Total_Units DESC;

------------------------------------------------------------

SELECT FORMAT([Arrival_Date], 'yyyy-MM') AS Month, SUM(Units) AS Total_Units
FROM Receipts_Detail
GROUP BY FORMAT([Arrival_Date], 'yyyy-MM')
ORDER BY Month DESC;

-------------------------------------------------------------

SELECT [Warehouse_Name], SUM(Units) AS Total_Units
From Receipts_Detail
Group By [Warehouse_Name]
Order By Total_Units

-------------------------------------------------------------

SELECT * FROM Orders_Detail

--------------------------------------------------------------

Select [MFG_P/N], SUM(Units_Sent) AS Total_Units
FROM Orders_Detail
Group By [MFG_P/N]
Order By Total_Units DESC

---------------------------------------------------------------

SELECT [Warehouse_Name], COUNT(*) AS Total_Shipments
FROM Orders_Detail
GROUP BY [Warehouse_Name];

-----------------------------------------------------------------

SELECT AVG(DATEDIFF(DAY, [Ordered_Date], [Finalized_Date])) AS Avg_Fulfillment_Days
FROM Orders_Detail

---------------------------------------------------------------

SELECT * FROM Orders_Detail
WHERE [Finalized_Date] > [Required_Date];

-----------------------------------------------------------------

SELECT * FROM Stock_On_Hand_By_Product

-----------------------------------------------------------------

SELECT DISTINCT [MFG_P/N]
FROM Stock_On_Hand_By_Product

------------------------------------------------------------------

SELECT DISTINCT [PO]
FROM Stock_On_Hand_By_Product

------------------------------------------------------------------

SELECT DISTINCT Category
FROM Stock_On_Hand_By_Product

-----------------------------------------------------------------