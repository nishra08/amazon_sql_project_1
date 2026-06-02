-- create table
drop table if exists amazon_sales;
CREATE TABLE amazon_sales (
    OrderID varchar(20) PRIMARY KEY,
    OrderDate DATE,

    CustomerID varchar(20),
    CustomerName VARCHAR(100),

    ProductID varchar(20),
    ProductName VARCHAR(150),
    Category VARCHAR(50),
    Brand VARCHAR(50),

    Quantity INT,

    UnitPrice NUMERIC(10,2),
    Discount NUMERIC(5,2),
    Tax NUMERIC(5,2),
    ShippingCost NUMERIC(10,2),
    TotalAmount NUMERIC(12,2),

    PaymentMethod VARCHAR(50),
    OrderStatus VARCHAR(50),

    City VARCHAR(100),
    States VARCHAR(100),
    Country VARCHAR(100),

    SellerID varchar
);

select * from amazon_sales;

select * from amazon_sales
limit 15

select count (*) from amazon_sales

-- data cleaning 
select * from amazon_sales
where orderid is null 


select * from amazon_sales
where orderdate is null 
or 
customerid is null
or 
customername is null
or 
productid is null
or 
productname is null 
or 
category is null 
or 
brand is null
or 
quantity is null 
or 
unitprice is null 
or 
discount is null 
or 
tax is null 
or 
shippingcost is null 
or 
totalamount is null 
or 
paymentmethod is null
or 
orderstatus is null 
or 
city is null 
or 
states is null 
or 
country is null
or 
sellerid is null ;

-- data expolation 

-- how many sales we have?
select count(*) as total_sales from amazon_sales

-- how many unique customers we have 
select count(distinct customerid) as total_customers from amazon_sales

--how many unique category we have 
select distinct category as total_category from amazon_sales


-- data analysis & business key problems & answers

--q.1 Which Product Category Generates the Most Revenue?

SELECT Category,
       SUM(TotalAmount) AS Revenue
FROM amazon_sales
GROUP BY Category
ORDER BY Revenue DESC;

--q.2  Which customers spend the most money?

SELECT CustomerID,
       CustomerName,
       SUM(TotalAmount) AS TotalSpent
FROM amazon_sales
GROUP BY CustomerID, CustomerName
ORDER BY TotalSpent DESC
LIMIT 10;

--q.3  How much revenue has the company generated?

SELECT SUM(TotalAmount) AS TotalRevenue
FROM amazon_sales;

--q.4  What are the best-selling products?

SELECT ProductName,
       SUM(Quantity) AS Sold
FROM amazon_sales
GROUP BY ProductName
ORDER BY Sold DESC;

--q.5  How many orders are Delivered, Pending, Returned ,Shipped or Cancelled?

SELECT OrderStatus,
       COUNT(*) AS TotalOrders
FROM amazon_sales
GROUP BY OrderStatus;

--q.6 How are sales changing month by month?

SELECT DATE_TRUNC('month', OrderDate) AS Month,
       SUM(TotalAmount) AS Revenue
FROM amazon_sales
GROUP BY Month
ORDER BY Month;

--q.7  Show categories whose total sales exceed 50,000?

SELECT Category,
       SUM(TotalAmount) AS Revenue
FROM amazon_sales
GROUP BY Category
HAVING SUM(TotalAmount) > 50000;

--q.8  Find customers who spent more than the average customer spending?

SELECT CustomerID,
       CustomerName,
       SUM(TotalAmount) AS TotalSpent
FROM amazon_sales
GROUP BY CustomerID, CustomerName
HAVING SUM(TotalAmount) >
(
    SELECT AVG(CustomerTotal)
    FROM
    (
        SELECT SUM(TotalAmount) AS CustomerTotal
        FROM amazon_sales
        GROUP BY CustomerID
    ) t
);

--q.9 Find orders whose amount is greater than at least one order from Chicago?

SELECT *
FROM amazon_sales
WHERE TotalAmount > ANY
(
    SELECT TotalAmount
    FROM amazon_sales
    WHERE City = 'Chicago'
);

--q.10  Find Top Revenue Cities (Above Average City Revenue)?

SELECT City,
       SUM(TotalAmount) AS Revenue
FROM amazon_sales
GROUP BY City
HAVING SUM(TotalAmount) >
(
    SELECT AVG(CityRevenue)
    FROM
    (
        SELECT SUM(TotalAmount) AS CityRevenue
        FROM amazon_sales
        GROUP BY City
    ) t
);

-- end of program --