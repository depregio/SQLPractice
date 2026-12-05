--CREATE TABLE
CREATE TABLE Products (
	ProductID INTEGER PRIMARY KEY AUTOINCREMENT,
	ProductName TEXT NOT NULL,
	Description TEXT,
	Price REAL NOT NULL,
	StockQuantity INTEGER NOT NULL,
	DateAdded DATE
);

--Standard full INSERT
INSERT INTO Products (ProductID, ProductName, Description, Price, StockQuantity, DateAdded)
VALUES (NULL, 'Wireless Headphones','Noise-Noise-canceling over-ear headphones', 59.99, 100, '2024-11-24');

--INSERT multiple rows
INSERT INTO Products (ProductName, Description, Price, StockQuantity, DateAdded) VALUES
('Bluetooth Speaker', 'Compact and portable with powerful sound', 79.99, 250, '2024-02-10'),
('Smart Watch', 'Tracks fitness and daily activities', 199.99, 130, '2024-03-15'),
('Gaming Mouse', 'High precision and customizable buttons', 49.99, 200, '2024-04-01');

--Partial INSERT (omitting columns that allow NULL)
INSERT INTO Products (ProductName, Price, StockQuantity)
VALUES ('Wireless Headphones', 59.99, 100);

--Basic SELECT statement (* = every)
SELECT * FROM Products

--SELECT specific columns
SELECT ProductName, Price FROM Products

--Filtering data with WHERE (to select specific rows)
SELECT ProductName, Price FROM Products
WHERE StockQuantity > 100;

--Sorting results with ORDER BY
SELECT ProductName, Price FROM Products
WHERE StockQuantity > 100
ORDER BY Price DESC;

--Limiting the number of results
SELECT ProductName, Price FROM Products
WHERE StockQuantity > 100
ORDER BY Price DESC
LIMIT 3;

--Eliminate duplicates with DISTINCT
SELECT DISTINCT StockQuantity FROM Products;	--DISTINCT acts on the resulting table.

--Combining multiple conditions
SELECT ProductName, Price, StockQuantity FROM Products
WHERE StockQuantity > 100 AND Price < 50;


/*
Exercises:
1)	Write a query to find all products with a Price greater than 20.
2)	Write a query to retrieve products that have a StockQuantity between 50 and 200.
3)	Write a query to list all distinct StockQuantity values in the Products table.
4)	Write a query to find the top 3 most expensive products using ORDER BY and LIMIT.
5)	Write a query to retrieve all products with a Price less than 30 or a StockQuantity greater than 300.
6)	Write a query to find all products added to the database after the the 30th of March, 2024, using the DateAdded column.
7)	Write a query to count the number of products with StockQuantity equal to 100 and a Price greater than 50.
8)	Write a query to list all products with StockQuantity greater than 200 and Price between 20 and 80, sorted by Price in ascending order.
9)	Write a query to find all products with StockQuantity less than 150 or a Price greater than 500, and that were added to the database before the the 30th of September, 2024.
10)	Combine the use of WHERE, ORDER BY, and LIMIT to find the top 5 cheapest products that have more than 50 units in stock, were added to the database after the the 1st of June, 2024, and have a Price less than 100.

Solutions:
1)	SELECT ProductName FROM Products
	WHERE Price > 20;
	
2) 	SELECT ProductName FROM Products
	WHERE StockQuantity BETWEEN 50 AND 200;
	
3)	SELECT DISTINCT StockQuantity FROM Products;

4)	SELECT ProductName FROM Products
	ORDER BY Price DESC
	LIMIT 3;
	
5)	SELECT ProductName FROM Products
	WHERE Price < 30 OR StockQuantity > 300;
	
6)	SELECT ProductName FROM Products
	WHERE DateAdded > '2024-03-30';
	
7) 	SELECT ProductName, StockQuantity FROM Products
	WHERE StockQuantity = 100 AND Price > 50;
	
8)	SELECT ProductName FROM Products
	WHERE StockQuantity > 200 
		AND (Price BETWEEN 20 AND 80)
	ORDER BY Price;

9)	SELECT ProductName FROM Products
	WHERE (StockQuantity < 150 OR Price > 500)
		AND DateAdded < '2024-09-30';

10)	SELECT 	ProductName FROM Products
	WHERE StockQuantity > 50
		AND DateAdded > '2024-06-01'
		AND Price < 100
	ORDER BY Price
	LIMIT 5;
*/


--Counting rows with COUNT
SELECT COUNT(*) AS TotalProducts
FROM Products;

--Summing values with SUM
SELECT SUM(Price * StockQuantity) AS TotalCatalogValue
FROM Products

--Finding averages with AVG
SELECT AVG(Price) AS AveragePrice
FROM Products;

--Finding minimum and maximum values
SELECT MIN(Price) AS CheapestProduct, MAX(Price) AS MostExpensiveProduct
FROM Products;

--Combining aggregate functions
SELECT COUNT(*) AS TotalProducts,
       SUM(Price) AS TotalPrice,
       AVG(Price) AS AveragePrice,
       MIN(Price) AS CheapestProduct,
       MAX(Price) AS MostExpensiveProduct
FROM Products;

/*
Exercises:
1)	Write a query to count the total number of rows in the Products table where the StockQuantity is greater than 50.
2)	Write a query to find the total value of the 5 most expensive products by summing the Price multiplied by StockQuantity.
3)	Write a query to calculate the average Price of all products added in the last 6 months.
4)	Write a query to retrieve the minimum and maximum Date of all products, displaying them in custom columns named EarliestProduct and LatestProduct.
5)	Write a query to count how many products have a Price greater than 200.
6)	Write a query to find the total value of all products added to the catalog after the 1st of July, 2024, by summing the Price multiplied by StockQuantity.
7)	Write a query to calculate the average Price of products with a StockQuantity greater than 100 and less than 300.
8)	Write a query to find the total number of products and their total catalog value for products added to the catalog before the 1st of November, 2024.
9)	Write a query to retrieve the minimum and maximum Price, the average Price, and the total number of products for the 10 cheapest products.
10)	Write a query to calculate the total number of products, total catalog value, average price, and the minimum and maximum prices for products with a Price greater than 100, a StockQuantity less than 500, and added after the 1st of October, 2024.

Solutions:
1)	SELECT COUNT(*) AS Over50Items	--COUNT(ProductID) does the same, but skips rows where ProductID is NULL (no one, in this case)
	FROM Products
	WHERE StockQuantity > 50;
	
2)	SELECT SUM(Price * StockQuantity) AS TotalValue
	FROM (
		SELECT Price, StockQuantity FROM Products
		ORDER BY Price DESC
		LIMIT 5
		);
		
3)	SELECT AVG(Price) AS AveragePrice
	FROM Products
	WHERE DateAdded > date('now', '-6 months');
	
4)	SELECT MIN(DateAdded) AS EarliestProduct,
		MAX(DateAdded) AS LatestProduct
	FROM Products;
		
5)	SELECT COUNT(*) AS PriceHigher200Products
	FROM Products
	WHERE Price > 200;
		
6)	SELECT SUM(Price * StockQuantity) AS TotalValue
	FROM Products
	WHERE DateAdded > '2024-07-01';
		
7)	SELECT AVG(Price) AS AveragePrice
	FROM Products
	WHERE StockQuantity > 100 AND StockQuantity < 300;
		
8)	SELECT COUNT(*) AS NumberOfProducts,
		SUM(Price) AS TotalCatalogValue
	FROM Products
	WHERE DateAdded < '2024-11-01';
		
9)	SELECT MIN(Price) AS LowestPrice,
		MAX(Price) AS HighestPrice,
		AVG(Price) AS AveragePrice,
		COUNT(*) AS NumberOfProducts
	FROM (
		SELECT Price FROM Products
		ORDER BY Price
		LIMIT 10
		);
			
10)	SELECT COUNT(*) AS NumberOfProducts,
		SUM(Price) AS TotalCatalogValue,
		AVG(Price) AS AveragePrice,
		MIN(Price) AS LowestPrice,
		MAX(Price) AS HighestPrice
	FROM Products
	WHERE Price > 100
		AND StockQuantity < 500
		AND DateAdded > '2024-10-01';
*/


--Deleting filtered data
DELETE FROM Products					--It is recommended to first use a SELECT and then a DELETE to avoid accidents.
WHERE ProductID IN (49,59,69,99);		--IN is shorthand for a chain of ORs on the same column.

--Deleting all rows from a table
DELETE FROM Products;

--Deleting a table
DROP TABLE Products;

--Updating with WHERE
UPDATE Products
SET Price = 19.99 WHERE ProductID = 5;

--Updating multiple columns
UPDATE Products
SET Price = 29.99, StockQuantity = 50
WHERE ProductID = 5;

--Updating all rows
UPDATE Products
SET StockQuantity = 100;

--Updating with complex conditions
UPDATE Products
SET Price = 9.99 
WHERE StockQuantity > 100 AND Price > 20;

--Using expressions in the SET clause
UPDATE Products
SET Price = Price * 1.1
WHERE StockQuantity > 100;


--Creating two tables
	DROP TABLE Products;

	CREATE TABLE Categories (
		CategoryID INTEGER PRIMARY KEY AUTOINCREMENT,
		CategoryName TEXT NOT NULL
	);

	CREATE TABLE Products (
		ProductId INTEGER PRIMARY KEY AUTOINCREMENT,
		ProductName TEXT NOT NULL,
		Price REAL NOT NULL,
		StockQuantity INTEGER NOT NULL,
		CategoryID INTEGER NOT NULL,
		FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID)	--This establishes the foreign key relationship, enforcing referential integrity.
		ON DELETE CASCADE	--If a category is deleted from Categories, all products associated with that CategoryID will be deleted from Products.
		ON UPDATE CASCADE	--If CategoryID in Categories is updated, the corresponding CategoryID in Products will be updated.
	);

	CREATE TABLE Reviews (
		ReviewId INT PRIMARY KEY,
		ProductId INT NOT NULL,
		ReviewText NVARCHAR(500),
		Rating INT,
		FOREIGN KEY (ProductId) REFERENCES Products(ProductId)
		ON DELETE CASCADE
		ON UPDATE CASCADE
	);

/*
Cascading options in SQL:
CASCADE: Automatically updates or deletes the dependent rows in the child table when the corresponding row in the parent table is updated or deleted.
SET NULL: Sets the foreign key in the child table to `NULL` when the corresponding row in the parent table is deleted or updated.
SET DEFAULT: Sets the foreign key in the child table to its default value when the corresponding row in the parent table is deleted or updated.
NO ACTION: No action is taken on the dependent rows when the corresponding row in the parent table is deleted or updated. If a dependent row violates referential integrity, an error is thrown.
RESTRICT: Similar to `NO ACTION`, but this ensures that no changes to the parent table will be allowed if there are dependent rows in the child table.
*/

--Populating these new tables
INSERT INTO Categories (CategoryName)
VALUES 
    ('Electronics'),
    ('Apparel'),
    ('Home & Kitchen'),
    ('Health & Beauty'),
    ('Sports & Outdoors');

INSERT INTO Products (ProductName, Price, StockQuantity, CategoryID) VALUES	-- Electronics (CategoryID = 1)
('Wireless Earbuds', 59.99, 150, 1),
('Smartphone Case', 14.95, 300, 1),
('Bluetooth Speaker', 39.99, 200, 1);

INSERT INTO Products (ProductName, Price, StockQuantity, CategoryID) VALUES	-- Apparel (CategoryID = 2)
('Mens Cotton T-Shirt', 19.99, 220, 2),
('Womens Athletic Leggings', 29.99, 180, 2),
('Unisex Hoodie', 49.95, 150, 2);

INSERT INTO Products (ProductName, Price, StockQuantity, CategoryID) VALUES	-- Home & Kitchen (CategoryID = 3)
('Ceramic Dinner Set (16 pcs)', 59.95, 90, 3),
('Non-Stick Frying Pan', 29.95, 120, 3),
('Memory Foam Pillow', 24.95, 140, 3);

INSERT INTO Products (ProductName, Price, StockQuantity, CategoryID) VALUES	-- Health & Beauty (CategoryID = 4)
('Vitamin C Serum', 29.95, 120, 4),
('Shampoo & Conditioner Set', 25.99, 140, 4),
('Body Lotion', 19.95, 200, 4);

INSERT INTO Products (ProductName, Price, StockQuantity, CategoryID) VALUES	--Sports & Outdoors (CategoryID = 5)
('Camping Tent (2-person)', 99.95, 60, 5),
('Hiking Backpack', 89.95, 70, 5),
('Stainless Steel Water Bottle', 24.95, 200, 5);

INSERT INTO Reviews (ReviewId, ProductId, ReviewText, Rating) VALUES
(1, 1, 'Great clarity and comfortable fit for workouts.', 5),
(2, 1, 'Battery lasts long, good value for the price.', 4),
(3, 4, 'Crisp resolution, excellent for editing videos.', 5),
(4, 4, 'Sleek design, but needs better cable management.', 4),
(5, 5, 'Responsive and smooth control for gaming.', 4);


--Inner join	--Retrieves only the rows where there is a match in both tables.
SELECT Products.ProductName, Reviews.ReviewText, Reviews.Rating
FROM Products	--FROM Products INNER JOIN Reviews ON ... is the modern, explicit way of writing FROM Products, Reviews + a matching condition.
INNER JOIN Reviews	--INNER JOIN = JOIN (alone)
ON Products.ProductId = Reviews.ProductId;

--Left join		--Retrieves all rows from the left table and the matching rows from the right table. If no match, NULL on right table values.
SELECT Products.ProductName, Reviews.ReviewText, Reviews.Rating
FROM Products		--This is the left table.
LEFT JOIN Reviews	--This is the right table.
ON Products.ProductId = Reviews.ProductId;

--Right join	--Retrieves all rows from the right table and the matching rows from the left table. If no match, NULL on left table values.
SELECT Products.ProductName, Reviews.ReviewText
FROM Reviews		--A RIGHT JOIN B = B LEFT JOIN A
RIGHT JOIN Products
ON Reviews.ProductId = Products.ProductId;

--Full join (full outer join)	--Retrieves all rows from both the left and right tables.
SELECT * FROM Products			--If there’s a match between the tables, the corresponding rows are combined.
FULL OUTER JOIN Categories		--If there’s no match, the result will include NULL values for columns in the table that doesn't have a match.
ON Products.CategoryID = Categories.CategoryID;


/*
Exercises:
1)	Use an INNER JOIN to list only products that have reviews.
2)	Use a LEFT JOIN to list every product and any reviews it has.
3)	Add WHERE Reviews.ProductId IS NULL to the LEFT JOIN to find products with no reviews.
4)	Select only ProductName, ReviewText, and Rating so you can clearly see which values came from each table.

Solutions:
1)	SELECT DISTINCT Products.ProductName
	FROM Products
	INNER JOIN Reviews
	ON Products.ProductId = Reviews.ProductId;
	
2)	SELECT Products.ProductName, Reviews.Rating, Reviews.ReviewText
	FROM Products		--Products on the left since there can be products without reviews. The opposite is not true.
	LEFT JOIN Reviews
	ON Products.ProductId = Reviews.ProductId;
	
3)	SELECT Products.ProductName			--WHERE clause can reference any column from the joined tables, whether or not it appears in the output.
	FROM Products
	LEFT JOIN Reviews
	ON Products.ProductId = Reviews.ProductId
	WHERE Reviews.ProductId IS NULL;	--WHERE applies after the join.
	
4)	SELECT Products.ProductName, Reviews.ReviewText, Reviews.Rating
	FROM Products
	FULL OUTER JOIN Reviews
	ON Products.ProductId = Reviews.ProductId;
*/


--Relationships
CREATE TABLE Orders (
    OrderID INTEGER PRIMARY KEY AUTOINCREMENT,
    OrderDate TEXT NOT NULL,
    CustomerName TEXT NOT NULL
);

CREATE TABLE OrderProducts (
    OrderID INTEGER,
    ProductID INTEGER,
    Quantity INTEGER NOT NULL,
    PRIMARY KEY (OrderID, ProductID),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID) ON DELETE CASCADE,
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID) ON DELETE CASCADE
);

INSERT INTO Orders (OrderDate, CustomerName) VALUES
('2025-08-01', 'Alice Nguyen'),
('2025-08-02', 'Bruno Silva'),
('2025-08-03', 'Chloe Dubois'),
('2025-08-04', 'Daniel Okafor'),
('2025-08-05', 'Emma Tan');
INSERT INTO OrderProducts (OrderID, ProductID, Quantity) VALUES
(1, 1, 2),
(1, 2, 1),
(2, 3, 1),
(2, 4, 2),
(3, 5, 1),
(3, 6, 1),
(4, 7, 3),
(4, 8, 1),
(5, 9, 2),
(5, 10, 1);

--One to one
--Any unique column (a primary key is always unique and not null) that references another unique column.

--One to many
--Any non unique column that references a unique column. Each product can have multiple reviews.

--Many to many
--A single order can contain multiple products, and a single product can be part of many different orders.
--This creates a many-to-many relationship between Orders and Products. There can be many orders with many products.
--
--However, a cell can only hold one value; the looked up reference from the parent is always one value only.
--This means that a relational table can only directly represent one-to-many or one-to-one relationships.
--A bridge table (or join/junction table) is needed to associate each product with their order.
--Without a bridge table, you'd have to duplicate rows or embed arrays, which would complicate things a lot.
--
--A bridge table is often named by concatenating the two parent table names.

--Composite keys
--The combination of multiple columns is used as a unique identifier for each row.
--This prevents having duplicate entries for the same product within the same order.

--Example of a many to many query	--Finds all the products ordered in a specific order.
SELECT Products.ProductName, OrderProducts.Quantity
FROM Products
JOIN OrderProducts 
ON Products.ProductID = OrderProducts.ProductID
WHERE OrderProducts.OrderID = 1;

--Custom example, reversed.			--Finds all the orders with the same specific product.
SELECT Orders.CustomerName, Orders.OrderDate, OrderProducts.Quantity
FROM Orders
JOIN OrderProducts
ON Orders.OrderID = OrderProducts.OrderID
WHERE OrderProducts.ProductID = 1;


--Syntax of group by
SELECT column_name, aggregate_function(column_name)	--The aggregate function works per group, not total.
FROM table_name
GROUP BY column_name;

--Counting the number of products in each category
SELECT CategoryID, COUNT(*) AS ProductCount
FROM Products
GROUP BY CategoryID;

--Calculating the total quantity ordered for each product id
SELECT ProductID, SUM(Quantity) AS TotalQuantityOrdered
FROM OrderProducts
GROUP BY ProductID;

--Calculating the total quantity ordered for each product name
SELECT Products.ProductName AS Name, SUM(op.Quantity) AS TotalQuantity
FROM OrderProducts op
JOIN Products ON op.ProductID = Products.ProductID
GROUP BY Products.ProductName;

--Total sales value per category
SELECT 
    C.CategoryName,
    SUM(OP.Quantity * P.Price) AS TotalMoneySpent
FROM OrderProducts OP	--Declaration of an alias
JOIN Products P ON OP.ProductID = P.ProductID
JOIN Categories C ON P.CategoryID = C.CategoryID
GROUP BY C.CategoryName;

--Grouping by price range
SELECT 		--CASE = if/else that evaluates to a value. Can be put anwyhere you can put a value since it outputs one.
    CASE	--No comma between branches, first match wins, ELSE is the default.
        WHEN P.Price < 25 THEN 'Under $25'	
        WHEN P.Price BETWEEN 25 AND 50 THEN '$25–$50'
        ELSE 'Over $50'
    END AS PriceRange,
    COUNT(*) AS ProductCount
FROM Products P
GROUP BY PriceRange;


/*
Exercises:
1)	Count the number of reviews for each ProductId.
2)	Find the average review rating for each ProductId.
3)	Join Products to Reviews and show ProductName with its average rating.
4)	Use HAVING to return only products with more than one review.

Solutions:
1)	SELECT Products.ProductId, COUNT(Reviews.ReviewId) AS NumberOfReviews
	FROM Products
	LEFT JOIN Reviews
		ON Products.ProductId = Reviews.ProductId
	GROUP BY Products.ProductId;
	
2)	SELECT Products.ProductId, AVG(Reviews.Rating) AS AverageRating
	FROM Products
	LEFT JOIN Reviews
		ON Products.ProductId = Reviews.ProductId
	GROUP BY Products.ProductId;
	
3)	SELECT Products.ProductName, AVG(Reviews.Rating) AS AverageRating
	FROM Products
	LEFT JOIN Reviews
		ON Products.ProductId = Reviews.ProductId
	GROUP BY Products.ProductId;
	
4)	SELECT Products.ProductName, COUNT(Reviews.ReviewId) AS NumberOfReviews
	FROM Products
	JOIN Reviews
		ON Products.ProductId = Reviews.ProductId 
	GROUP BY Products.ProductId
	HAVING COUNT(Reviews.ReviewId) > 1;
*/


--When to create tables
--A table should represent a single, logical entity in your business domain.

--Ask yourself these questions: Does this data describe a specific entity? If yes, create a table.
--Will this data need to relate to other entities? If yes, determine relationships (e.g., one-to-many, many-to-many).

--Fact vs dimension tables
--Think of a fact table as a spreadsheet of transactions—each row is a sale, a click, or a shipment.
--The dimension tables are like lookup sheets that explain what each product is, who the customer was, and when it happened.

--Structuring tables for scalability
--When designing tables, think beyond the immediate data needs.
--Use primary keys to uniquely identify each row, and foreign keys to enforce relationships between tables.
--This not only maintains data integrity but also improves query performance by allowing the database engine to optimize joins and lookups.

--Normalization vs practicality
--1NF: Eliminate repeating groups—each field should contain atomic values.
--2NF: Ensure that all non-key attributes are fully dependent on the primary key if composite.
--3NF: Remove transitive dependencies—non-key attributes should not depend on other non-key attributes.
--However, over-normalization can lead to excessive joins and complexity.
--In reporting-heavy systems, like data warehouses, it's sometimes better to denormalize selectively for performance.


/*
Advanced topics:

	- Common Table Expressions (CTEs): Temporary named result sets used within a query.
	- Recursive Queries: Use CTEs to traverse hierarchical structures (e.g. categories, comments).
	- Set Operations: UNION, INTERSECT, EXCEPT — combine or compare result sets.
	- Pivoting and Unpivoting: Transform rows into columns (PIVOT) and vice versa (UNPIVOT).
	- CASE Statements: Conditional logic inside queries.
	- Advanced JOIN Techniques: FULL OUTER JOIN, CROSS JOIN, SELF JOIN.
	- Subqueries (Correlated and Non-Correlated): Embed queries inside SELECT, FROM, or WHERE.
	- EXISTS vs IN vs JOIN: Different ways to filter based on related data.
	- NULL Handling: IS NULL, COALESCE, NULLIF, IFNULL.
*/