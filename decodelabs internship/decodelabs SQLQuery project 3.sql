SELECT
     COUNT(*) AS TotalOrders,
     SUM (totalprice) AS TotalRevenue,
     AVG(TotalPrice) AS AverageOrderValue
FROM [Cleaned Dataset]; 

SELECT PRODUCT,
       SUM (Totalprice) AS Revenue
FROM [Cleaned Dataset]
GROUP BY PRODUCT
ORDER BY Revenue DESC;

SELECT Product,
       COUNT(*) AS OrderCount
FROM [Cleaned Dataset]
GROUP BY Product
ORDER BY OrderCount DESC;

SELECT OrderStatus,
       COUNT(*) AS TotalOrders
FROM [Cleaned Dataset]
GROUP BY OrderStatus
ORDER BY TotalOrders DESC;

SELECT ReferralSource,
       SUM(TotalPrice) AS Revenue
FROM [Cleaned Dataset]
GROUP BY ReferralSource
ORDER BY Revenue DESC;

SELECT PaymentMethod,
       COUNT(*) AS NumberOfOrders
FROM [Cleaned Dataset]
GROUP BY PaymentMethod
ORDER BY NumberOfOrders DESC;

SELECT CouponCode,
       COUNT(*) AS OrdersUsingCode,
       SUM(TotalPrice) AS Revenue
FROM [Cleaned Dataset]
GROUP BY CouponCode
ORDER BY Revenue DESC;

SELECT COUNT(*) AS Repeatcustomers
FROM (
    SELECT customerid
    FROM [Cleaned Dataset]
    GROUP BY customerid
    HAVING COUNT(DISTINCT orderid) > 1)t;