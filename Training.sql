/* 
this the Training of SQL
this SQL is based on SQL Server [microsoft]
some code do not work with MySQL so 
you better be noticed


thing that is not excist in MySQL
- FULL JOIN
*/

USE MyDatabase;

SELECT customer_id , sales
FROM orders ;


SELECT *
FROM customers
ORDER BY score DESC;


SELECT * 
FROM customers
ORDER BY country ASC , score DESC;

SELECT country , sum(score) AS totalScore
FROM customers
GROUP BY country; 


SELECT 
	country, 
    sum(score), 
    COUNT(id)
FROM customers
GROUP BY country;



SELECT 
	country , 
    AVG(score) AS AvgScore
FROM customers
WHERE score != 0
GROUP BY country 
HAVING AvgScore > 430;



SELECT 
	country , 
    AVG(score) AS AvgScore
FROM customers
WHERE score != 0
GROUP BY country 
HAVING AvgScore > 430;



SELECT DISTINCT 
	country 
FROM customers;

/* filter the data (operations) */
# 1.Comprasion Operators
# 2.Logical 
# 3.Range
# 4.Membership 
# 5.Search

-- 1.Comprasion: Expr opt Expr
-- = : if the two values are equal
SELECT *
FROM customers 
WHERE country = 'Germany';

-- <> (is eqiuvalent with !=)  , != : not equal , bigger , lower than , not equal

# retrun customers who are NOT from Germany

SELECT * 
FROM customers
WHERE country != 'Germany'; 

-- greater than > , >=

SELECT * 
FROM customers
WHERE score > 500; 

SELECT * 
FROM customers
WHERE score >= 500; 

-- Less than < , <=


# 2.Logical 

-- AND: all conditions must be True

SELECT * 
FROM customers
WHERE country = 'USA' AND score > 500;

-- OR: atleast ONE condition must be TRUE

SELECT * 
FROM customers
WHERE country = 'USA' OR score > 500;


-- NOT: Exculde the matching values

SELECT *
FROM customers
WHERE NOT score < 500;


# 3.Range

-- BETWEEN: check if a value is between a specific range
-- Lower , Upper boundary (inclusive: meaning the lower and upper bounds are 
-- actually count we have a closed interval)

SELECT * 
FROM customers
WHERE score >= 100 AND score <= 500;


SELECT * 
FROM customers
WHERE score BETWEEN 100 AND 500;



-- IN , NOT IN : is it a member of a list?

SELECT * 
FROM customers
WHERE country IN ("USA" , "Germany");

-- SEARCH: 
# LIKE: specific patterns in your TEXT
# %: ANYTHING , _: one character 

SELECT * 
FROM customers
WHERE first_name LIKE 'M%';

SELECT * 
FROM customers
WHERE first_name LIKE '%n';

SELECT * 
FROM customers
WHERE first_name LIKE '%r%';


SELECT * 
FROM customers
WHERE first_name LIKE '__r%';


/* Data Transformation and Data Cleaning */
# String Function
# Functions:
# 1. Single Row Function
	# String , numric , Data & Time , NULL 
# 2. Multi-Row Function
	# Aggregate , Window
    
-- String Functions
# Manipulation
## Concat

SELECT 
	first_name, 
	country,
	CONCAT(first_name,' ' ,country) AS first_country 
FROM customers;

## UPPER and LOWER

SELECT
	LOWER(first_name) AS Low_name
FROM customers;

SELECT
	UPPER(first_name) AS Up_name
FROM customers;


## TRIM
# Removes Leading and trailing Spaces
SELECT
	first_name
FROM customers
WHERE first_name != TRIM(first_name);

## replace
# replace a chracter with a new one
SELECT  '123-456-789' AS Phone,
REPLACE('123-456-789' , '-' , '') AS Clean_Phone;

SELECT  'report.txt' AS report,
REPLACE('report.txt' , '.txt' , '.csv') AS Changed_file;



# Calculation
## LENGTH: how many characters you have , you will get always a number


SELECT 
	first_name ,
    LENGTH(first_name) AS count_firstname
FROM customers;


# String Extraction
## LEFT : LEFT(value , how many numbers you want to extract?)

SELECT 
	first_name , 
    LEFT(first_name , 2) AS extracted_name
FROM customers;

## RIGHT : 

SELECT 
	first_name , 
    RIGHT(first_name , 2) AS extracted_name
FROM customers;

## Substring :
# we want to extract part of the string
# SUBSTRING(value , start , length)

SELECT 
	first_name ,
    SUBSTRING(TRIM(first_name) , 2 , LENGTH(first_name) ) AS Sub_string
FROM customers;



-- Number Functions
# ROUND : 
SELECT 
	3.516 , 
    ROUND(3.516 , 2) AS round2_number,
    ROUND(3.516 , 1) AS round1_number,
    ROUND(3.516 , 0) AS round0_number;

# ABS: absolute the number
SELECT -10 ,
	ABS(-10);


 
 
USE salesdb;
-- Date and Time in SQL
# DATE: YEAR - MONTH - DAY
# TIME: HOUR - Minutes - SECONDS
# TIMESTAMP 
## 1) part extraction 
### we have 7 different functions
-- DAY , MONTH , YEAR they will return the said thing from the date
SELECT
	orderid, 
    creationtime,
    MONTH(creationtime) AS MonthOfDate,
	YEAR(creationtime) AS YearOfDate,
	DAY(creationtime) AS DayOfDate
FROM orders;

-- DATEPART(part , date): return specific part of the date as a number

SELECT
	orderid, 
    creationtime,
   /* 
	DATEPART(YEAR , creationtime), 
	DATEPART(MONTH , creationtime),
	DATEPART(DAY , creationtime)
	this function is in SQL Server (microsoft) 
	do not work in MySQL this function will return 
    the same values as the function below
	so do not worry about that 
    ## most importantly idk about the quarter, ##
    ## weeks values that get into DATEPART ##
    ## so when im getting connected i will ##
    ## find out about that how those thing work. ##
    */ 
    MONTH(creationtime) AS MonthOfDate,
	YEAR(creationtime) AS YearOfDate,
	DAY(creationtime) AS DayOfDate
FROM orders;


-- DATENAME(part , date): return name of the date e.g 1 --> january 
## do not work on MySQL
## they are a string values but DATEPART is an integer
## Human readibility 



-- DATETRUNC(part , date): 
# yeah sure this one do not excist too
## this one gonna reset the level you want to reset turned it to 00
## 45 video in the udemy Course if you got confused
## that is GOOD function find out about this 

-- EOMONTH: end of the month

SELECT
	orderid, 
    creationtime,
    MONTH(creationtime) AS MonthOfDate,
	YEAR(creationtime) AS YearOfDate,
	DAY(creationtime) AS DayOfDate
FROM orders;



-- How many Orders were placed each year?

SELECT
	YEAR(orderdate),
    COUNT(*) AS NumberOfOrders
FROM orders
GROUP BY YEAR(orderdate);



-- How many Orders were placed each MONTH?

SELECT 
	MONTH(orderdate) ,
    COUNT(*) 
FROM orders
GROUP BY MONTH(orderdate);


-- How many Orders were placed each MONTH of february ?

SELECT 
	*
FROM orders
WHERE MONTH(orderdate) = 2;



## 2) Format 
/* what Format in datetime mean?
DATE TIME format is something like this 
and they are case sensitive
YYYY - MM - dd , HH:mm:ss
*/

/* what formatting means ?
when we are talk about formatting
we actually talking about how the
data would look like?

so there is two methods
2.1: format: we can use different combination 
of MMM YY and so on and get another look at our data

2.2: convert: int this case we are gonna put some 
style number that can change the number that we are
dealing with

FORMAT(value ,format , [,culture])


*/

## format VIDEO number 50
SELECT
	orderID,
    creationtime,
    FORMAT(creationtime , 'MM-dd-yyyy') AS mm # here it seperated the values 3 by 3 like the old times
    # idk why it doesn't work here it doesn't change the format
FROM orders; 


## convert(data_type , value , [,style]) , video 51
## convert(int , '124')

SELECT 
	-- CONVERT( INT , '123') AS StringToInteger,
--     CONVERT( DATE , '2025-09-21') AS [StringToInteger]
    CONVERT( DATE , creationtime) AS [StringToInteger]
FROM orders;



/* what casting mean?
when we change the data type to one another
in format case we just make the date look
some other way but not in casting.

"123" -- as number --> 123
date --> string and so on 

CAST() */


-- CAST(value AS data_type) video 52
-- you should find the corresponding keywords in Mysql
SELECT
	CAST('2025-09-23' AS date ) AS StringToDate,
    CAST(1234 AS CHAR ) AS IntegerToCharacter;
    
    

## 3) Calculations(add , diff) 

/*-- 3.1 DATEADD not supported
DATEADD(part , interval , date)
it just add the numbers to your date meaning
when you add 3 to year if we have 2025 it get to 
2028 , and you can subtract dates by eachother too
*/

/*-- 3.2 DATEDIFF video 54
DATEDIFF(part , start_date , end_date)
it subtract dates by eachother
e.g. when you want to find out about the days that
it took the order was submitted and the day of the 
shipment
*/

SELECT 
	orderdate ,
    shipdate ,
    DATEDIFF(shipdate , orderdate) AS latency
FROM orders;

## 4) Validation
# do not excist
-- ISDATE()

SELECT 
    DATE(orderdate)
FROM orders;



-- NULLS
/*
NULL means NOTHING.
not zero , not empty string
*/
# Replace values
-- 1. ISNULL() but in mySQL is IFNULL()
	-- ISNULL(value , replacement_value)
    -- only two values
    -- you can put a Column in replacement_value too.
    
-- 2. COALESCE() USAULLY people stick with this one
    -- LIST of many values you can have backup for each replacement
    -- Unlimeted 
    -- e.g. COALESCE(value_1 , value_2 , 'unkown')

## USE CASES: 
-- 1.Null handling before data aggregation

SELECT 
	customerid,
	IFNULL(score , 0),
	score,
    AVG(score) OVER () AvgScore, # that is window
    AVG(COALESCE(score, 0)) OVER () AvgScore_clean
FROM salesdb.customers;


-- 2. Handle Nulls before Math operations
# NULL + 5 = NULL , NULL + 'B' = NULL

SELECT 
--     COALESCE(firstname , ''),
--     COALESCE(lastname , ''),
	concat(COALESCE(firstname , '') ," ", COALESCE(lastname , '')) AS FullName,
    COALESCE(score, 0)+ 10 AS scorePlus10
FROM salesdb.customers;


-- 3. Handle Nulls before doing joins
# when we have NULLS in 
# our key values when trying to join 
# our tables together, if you dont you will lose records


-- 4. Handle Nulls Sorting the Data
/*
- NUll gonna be at the lowest when soring the value 
when you use ASCENDING 

- NUll gonna be at the Lowest when soring the value 
when you use DESC
video 62
*/

SELECT 
	customerid,
	score ,
    CASE WHEN score IS NULL THEN 1 ELSE 0 END AS flag
FROM salesdb.customers
ORDER BY flag ASC ;


-- 3. NULLIF()
/* what that gonna do?
it gonna compare two values and 
if they are Equal that gonna return NULL
First value if they are not equal

NULLIF(value_1 , value_2)
*/

# 1. usecase: preventing from dividing ZERO
# but MySQL handle this by itself it was a problem in 
# SQL sever
SELECT 
	orderid
	sales,
    quantity,
    sales / quantity AS Price
FROM salesdb.orders;



# Boolean
-- IS NULL 
-- IS NOT NULL
# return TRUE when is null and vice versa

SELECT 
	shipaddress IS NULL,
    shipaddress IS NOT NULL
FROM salesdb.orders;

# usecase 
# 1. Searching for missing information
SELECT 
	*
FROM salesdb.customers
WHERE score IS NULL;

SELECT 
	*
FROM salesdb.customers
WHERE score IS NOT NULL;


# 2. fint the not similar (not matching) rows
# Left Anti joins
-- list all detail about the customers that did not placed any order
SELECT 
	c.*,
    o.orderid
FROM salesdb.customers AS c
LEFT JOIN salesdb.orders AS o
ON c.customerid = o.customerid
WHERE o.customerid IS NULL;

/*
DIFFERENCES BETWEEN
nulls: NOTHING , empty string: zero characters , Blank space
the way to find them out is to get the length of your data
**video 66**
*/

/*
-- DATA policy
1. only use: NULLs and empty strings but **avoid** blank spaces (they are EVIL)
TRIM function can do that for you

2. only use: NULLs but **avoid** blank spaces (they are EVIL) and empty strings
	video 66 4 minute
3. only use: Unkowns and fuck everything else
    you can use COALESCE
    
if you want to do some work on the data use NULLs and if you are
gonna present the data use the keyword Unknown to showcase
some readibilty
*/


/*
CASE STATEMENT: 
	it go through the condtions and the first one that
    is met with the condition then it show the corresponding
    result.
    
(it is like IF)

CASE 
	WHEN (condition1) THEN result1
	WHEN (condition2) THEN result2
    ...
    ELSE result
END
*/

/* USE CASES
1) most important usecase for CASE STATEMENTS is to do 
Data transformation 
- Categorize the data

2) MAPPING: transform the values from one form to another

3) Handling NuLLs
handle nulls using case

4) Conditional Aggregation
target analysis on specific subset of the dataset


*/


SELECT 
	category ,
	SUM(sales) AS totalSales
FROM(
	SELECT 
		orderid , 
		sales , 
		CASE 
			WHEN sales > 50 THEN 'HIGH'
			WHEN sales BETWEEN 20 AND 50 THEN 'MEDIUM'
			WHEN sales < 20 THEN 'LOW'
		END AS category 
	FROM salesdb.orders
) AS t
GROUP BY category
ORDER BY totalSales DESC;


# CASE RULES
-- Data types of the result must match to eachother
-- you can use case statements everyWhere



-- USE case number 2 here

SELECT 
	employeeid ,
	gender,
    CASE
		WHEN gender = 'M' THEN 'MALE'
        WHEN gender = 'F' THEN 'FEMALE'
        ELSE 'Not Available'
    END AS fullGender
FROM salesdb.employees;


SELECT 
	customerid,
    country,
    CASE
		WHEN LOWER(country) = 'germany' THEN 'DE'
        WHEN LOWER(country) = 'USA' THEN 'US'
        ELSE 'N/A'
    END AS AbCountry
FROM salesdb.customers;

SELECT DISTINCT 
	country
FROM salesdb.customers;


# QUICK FORM of CASE STATEMENTS
/*
CASE country

	condtions
END
only one column 
and equal operation

<recommended that use full form of CASE statements
*/



SELECT 
	customerid,
    country,
    CASE LOWER(country)
		WHEN 'germany' THEN 'DE'
        WHEN 'USA' THEN 'US'
        ELSE 'N/A'
    END AS AbCountry
FROM salesdb.customers;

SELECT DISTINCT 
	country
FROM salesdb.customers;


-- usecase number three
SELECT 
	customerid,
    lastname,
    score,
    
	CASE
		WHEN score IS NULL THEN 0
        ELSE score
    END AS cleanedScore,
    
    AVG(score) OVER() AS AvergeScore ,
    
    AVG(CASE
			WHEN score IS NULL THEN 0
			ELSE score
		END) OVER() AS CleanedAvergeScore

FROM salesdb.customers;



-- USECASE number 4
-- USE Indicator function
SELECT 
    customerid,
    SUM(CASE
		WHEN sales > 30 THEN 1
        ELSE 0
    END) AS HIGHTotalOrders,
    COUNT(*) AS TotalOrders
FROM salesdb.orders
GROUP BY customerid;






-- Data Combinations

/* 1) set operators

When we are talking about combining rows together we
use "Set Operators"
stacking tables like append

1.1 Union
1.2 Union ALL
1.3 Except
1.4 Intersect

condition:
** same columns **

*/

/* 2) joins

We have LEFT and RIGHT parameters
When we are talking about combining columns together we
use "Joins"

2.1 inner join
2.2 full join
2.3 left join
2.4 right join

condition:
** key column **


*/

-- JOIN TYPES

/* NO JOIN:
getting all the data from the tables 
and not combining them at all

we have separate result
*/

SELECT *
FROM salesdb.customers;

SELECT *
FROM salesdb.orders;

/* INNER JOIN:
return only the matching rows from the tables

ONLY MATCHING

// only common data //

*/

USE MyDatabase;
-- get the customers that bought something
SELECT 
	customers.id,
	customers.first_name,
    orders.order_id,
    orders.sales
FROM customers
INNER JOIN orders
ON customers.id = orders.customer_id;


-- you can set allias [AS] to shortend the name of tables 
SELECT 
	c.id,
	c.first_name,
    o.order_id,
    o.sales
FROM customers AS c
INNER JOIN orders AS o
ON c.id = o=.customer_id;



/* LEFT JOIN:
return all the rows from the LEFT [all rows] table 
and the common rows from the right table

// orders of the tables matter this time //


*/


-- get all customers when they bought something inculde the
-- customers that did not bought something

SELECT 
	c.id,
	c.first_name,
    o.order_id,
    o.sales
FROM customers AS c
LEFT JOIN orders AS o
ON c.id = o.customer_id;



/* RIGHT JOIN:

oposite of LEFT JOIN


*/


SELECT 
	c.id,
	c.first_name,
    o.order_id,
    o.sales
FROM customers AS c
RIGHT JOIN orders AS o
ON c.id = o.customer_id;

-- they are the same

SELECT 
	c.id,
	c.first_name,
    o.order_id,
    o.sales
FROM orders AS o
LEFT JOIN customers AS c
ON c.id = o.customer_id;

/* FULL JOIN:

EVERYTHING FROM BOTH TABLES

*/

-- i got ERROR when using FULL in MySQL
SELECT 
	c.id,
	c.first_name,
    o.order_id,
    o.sales
FROM orders AS o
FULL JOIN customers AS c
ON c.id = o.customer_id;



/* LEFT ANTI JOIN :

just the left table w/o the matching data on the 
right table

*/

-- the customers that did not placed any orders
SELECT 
	c.id,
	c.first_name,
    o.order_id,
    o.sales
FROM customers AS c
LEFT JOIN orders AS o
ON c.id = o.customer_id
WHERE o.customer_id IS NULL;



/* RIGHT ANTI JOIN :

the same but opposite of 
the last one

*/

-- invalid customers

SELECT 
	c.id,
	c.first_name,
    o.order_id,
    o.sales
FROM customers AS c
RIGHT JOIN orders AS o
ON c.id = o.customer_id
WHERE c.id IS NULL;


SELECT 
	c.id,
	c.first_name,
    o.order_id,
    o.sales
FROM orders AS o
LEFT JOIN customers AS c 
ON c.id = o.customer_id
WHERE c.id IS NULL;


/* FULL ANTI JOIN :

do not match in any table
only unmatching data

first step is to join them
second step is to codition them
with WHERE IS NULL
*/

SELECT 
	c.id,
	c.first_name,
    o.order_id,
    o.sales
FROM orders AS o
FULL JOIN customers AS c 
ON c.id = o.customer_id
WHERE c.id IS NULL 
OR
WHERE o.customer_id IS NULL;



SELECT 
	c.id,
	c.first_name,
    o.order_id,
    o.sales
FROM customers AS c 
LEFT JOIN orders AS o
ON c.id = o.customer_id
WHERE o.customer_id IS NOT NULL;


/* CROSS JOIN [cartesian join]:

we get all combinations between two tables

WE DO NOT CARE ABOUT MATCHING KEYS 

you can see all the combinations that is there
*/

SELECT *
FROM customers
CROSS JOIN orders;



/* HOW CAN WE CHOOSE ?

i screenshoted the decision tree in obsidian/ML/SQL

*/

/* MULTIPLE TABLE JOINS


*/

SELECT 
	o.orderid AS orderid,
    c.firstname AS customerName,
    p.product AS productName,
    o.sales AS sales,
    p.price As productPrice,
    e.firstname AS employeeName
FROM salesdb.orders As o

LEFT JOIN salesdb.customers AS c
ON o.customerid = c.customerid

LEFT JOIN salesdb.employees AS e
ON o.salespersonid = e.employeeid

LEFT JOIN salesdb.products AS p
ON o.productid = p.productid ;



-- SET OPERATORS
/*

SYNTAX:

UNION
UNION ALL
EXCEPT
INTERCEPT

to different queries and 
put a set operator between them.

/// BEST PRACTICES ///
- DO NOT USE * when you're combining tables together.
- SOURCE THE TABLE THAT YOU ARE GETTING THE ROWS FROM.


# rule 1:
- You can use set operations between all SQL clauses
but only once ORDER BY by the end of the sql code.

# rule 2:
- number of columns should be same from the two tables.

# rule 3:
- the datatypes should match to eachother and be compatible.

# rule 4:
- the order of the columns in each query must be the same.

# rule 5:
- the first query name Alias will make it to the output

# rule 6:
- CORRECT COLUMNS: not having a ERROR in SQL
 doesn't mean you are showing correct output

*/


SELECT
	firstname AS name,
    lastname AS last
FROM salesdb.customers

UNION

SELECT
	firstname AS bjfbkfbj ,
    lastname AS vfdjbdo
FROM salesdb.employees;



SELECT
	firstname,
    lastname 
FROM salesdb.customers

UNION

SELECT
lastname ,
	firstname 
    
FROM salesdb.employees;


-- UNION: returns all distinct values from the table.
-- it will remove the duplicates.
SELECT 
	firstname , 
    lastname
FROM salesdb.customers

UNION 

SELECT 
	firstname , 
    lastname
FROM salesdb.employees;

-- UNION ALL: return all rows from the queries
-- will not drop duplicates (the only set operator that do not remove duplicates)
-- better performance (if you know you don't have duplicates) , when you want to check if there is a duplicate.


SELECT 
	firstname , 
    lastname
FROM salesdb.customers

UNION ALL

SELECT 
	firstname , 
    lastname
FROM salesdb.employees;


-- EXCEPT: returns unique values from 
-- first table that are not in second table
-- the people who are not employees


SELECT 
	firstname , 
    lastname
FROM salesdb.customers

EXCEPT

SELECT 
	firstname , 
    lastname
FROM salesdb.employees;




SELECT 
	firstname , 
    lastname
FROM salesdb.employees

EXCEPT

SELECT 
	firstname , 
    lastname
FROM salesdb.customers;




-- INTERSECT: return values that are both in the query.

SELECT 
	firstname , 
    lastname
FROM salesdb.employees

INTERSECT 

SELECT 
	firstname , 
    lastname
FROM salesdb.customers;


/* USE cases video 93

1)	combining similar tables together
	and getting away with one query instead of 
	multiple queries

2) 


*/

SELECT 
	'ORDERS' AS SourceTable,
	orderdate , 
	sales
FROM salesdb.orders
UNION
SELECT 
'ORDERSArchive' AS SourceTable,
	orderdate ,
    sales
FROM salesdb.orders_archive
ORDER BY orderdate;



/* WINDOWS
Data aggregation:
you gonna compress multiple rows to get to one numbers
ADVANCED 

aggregate functions: (is in both Group by and in window function)
- COUNT
- SUM
- Average (avg)
- MAX
- MIN

Rank functions:
- row_number
- 

Value functions:

*/


SELECT
    Country,
	COUNT(*) AS countOrders,
	SUM(sales) AS totalSum, 
    AVG(sales) AS avgSales,
    MAX(sales) AS highestSales,
    MIN(sales) AS lowestSales
FROM salesdb.orders AS o
LEFT join salesdb.customers AS c
ON o.customerid = c.customerid
GROUP BY country ;



SELECT *
FROM salesdb.customers;

SELECT *
FROM salesdb.orders;


SELECT 
	country,
	COUNT(*) AS Customers,
    AVG(score) AS avgScore,
    MAX(score) AS MaxScore,
    MIN(score) AS MinScore,
    SUM(score) AS sumScore
FROM salesdb.customers
GROUP BY country;


-- WINDOW FUNCTIONS
/*
the number of rows is dependent on 
the category of the 'products'.
can change the granularity of the output

but in the case of window function the
e.g. sum will be appear in the in each 
rows with the products == 'cap'
keep the details of the tables

// row level calculations //
*/


-- find the total sales across all orders
SELECT 
SUM(sales) AS TotalSales
FROM salesdb.orders;

-- find the total sales across all orders for each products
SELECT 
	p.product,
	o.SUM(sales)
FROM salesdb.orders AS o
LEFT JOIN salesdb.products AS p
ON p.productid = o.productid;



SELECT 
	productid,
    SUM(sales) AS TotalSales
FROM salesdb.orders
GROUP BY productid;



SELECT 
	productid,
    SUM(sales) AS TotalSales
FROM salesdb.orders
GROUP BY productid;



SELECT 
	orderid,
    orderdate,
	productid,
    SUM(sales) OVER( PARTITION BY productid) AS TotalSales 
FROM salesdb.orders;



/* Window function:
inside the over clause we have
PARTITION BY: very similar to the GROUP BY, how to divide the data
ORDER BY
FRAME

*/



SELECT 
	orderid,
    orderdate,
    SUM(sales) OVER (PARTITION BY MONTH(orderdate))
FROM salesdb.orders;


SELECT 
	orderid,
    orderdate,
    SUM(sales) OVER (PARTITION BY productid) AS SalesByProduct
FROM salesdb.orders
ORDER BY productid DESC;


SELECT 
	orderid,
    orderdate,
    SUM(sales) OVER () AS TotalSales,
    SUM(sales) OVER (PARTITION BY productid) AS SalesByProduct
FROM salesdb.orders
ORDER BY productid DESC;


SELECT 
	orderid,
    orderdate,
    orderstatus,
    SUM(sales) OVER () AS TotalSales,
    SUM(sales) OVER (PARTITION BY productid) AS SalesByProduct,
    SUM(sales) OVER (PARTITION BY productid, orderstatus ) AS SalesByProductAndStatus -- spliting the data with two dimenstion
FROM salesdb.orders
ORDER BY productid DESC;




SELECT 
	orderid,
    orderdate,
    orderstatus,
    SUM(sales) OVER () AS TotalSales,
    SUM(sales) OVER (PARTITION BY productid) AS SalesByProduct,
    SUM(sales) OVER (PARTITION BY productid, orderstatus ) AS SalesByProductAndStatus -- spliting the data with two dimenstion
FROM salesdb.orders;


-- Order by in OVER window: is gonna sort data in the window
-- and it is required in the rank and value Functions
-- and optional in aggregating function

SELECT
	orderid,
    orderdate,
    sales,
	RANK() OVER (ORDER BY sales DESC ) AS RankSales
FROM salesdb.orders;


-- WINDOW FRAME clause: ROWS UNBOUNDED PRECEDING 
/*

it is something like CDF
- comulative density function

FRAME TYPES :
- ROWS
- RANGE

-----

BOUNDARY:
lower
- CURRENT ROW
- N PRECEDING
- UNBOUNDED PRECEDING

-----

BOUNDARY:
higher

- CURRENT ROW
- N FOLLOWING
- UNBOUNDED FOLLOWING

-----

RULES:
#1: you can use window function ONLY in SELECT and ORDER BY clauses.
	/ we can NOT use the window to filter our data
	like in WHERE and GROUP BY.

#2: you can not nest the window function. meaning
	using a window function inside another window function
#3: window function gonna be excuted AFTER SQL run the WHRERE clause.
#4: [most interesting] the expression that you use inside the OVER 
Should be the part of the group by and meaning it should be selected.
first build the group by and then use window function that you grouped 
previously.


WINDOWS function can be used only in SELECT and ORDER BY clauses.
Window fucntions are more dynamic
if you have simple tasks use Group by


*/



SELECT 	
	customerid , 
    SUM(sales) AS TotalSales,
    RANK() OVER (ORDER BY SUM(sales) DESC) AS RankCustomers
    -- rank function is always required by ORDER BY parameter.
FROM salesdb.orders

GROUP BY customerid;




-- WINDOW AGGREGATE FUNCTION.
-- 	window COUNT. DO NOT CARE ABOUT THE NULLs, we just count rows if you put * or 1 [the 1 is the same as *] in the COUNT function
-- if you specifiy a column it will only return non-NULLs from that column. COUNT(column) 
-- it can allows all datatypes because it count rows.
SELECT 
	productid,
	COUNT(*) OVER (PARTITION BY productid) AS PrCounted
FROM salesdb.orders;


SELECT 
	productid,
	COUNT(sales) OVER (PARTITION BY productid) AS PrCounted
FROM salesdb.orders;


-- find the total number of orders
-- OVERALL ANALYSIS, finding the BIG numbers
SELECT
	COUNT(*) AS TotalOrders
FROM salesdb.orders;


-- more details
SELECT
	orderid,
    orderdate,
	COUNT(*) OVER () AS TotalOrders
FROM salesdb.orders;

-- find the total number of orders for each customer
-- GROUPED ANALYSIS
SELECT 
	customerid,
	COUNT(*) OVER (PARTITION BY customerid) AS OrdersByCustomers
FROM salesdb.orders;

-- find the total number of orders + add all customers details.

SELECT
	c.customerid,
    c.firstname,
    c.lastname,
    c.country,
    c.score,
    COUNT(*) OVER () AS TotalOrders
FROM salesdb.orders AS o
JOIN salesdb.customers AS c
ON o.customerid = c.customerid;

    
SELECT *
FROM salesdb.customers;


SELECT 
	* ,
    COUNT(*) OVER () totalcustomers
FROM salesdb.customers;

-- Data quality Check.
SELECT 
	* ,
    COUNT(*) OVER () totalcustomers,
    COUNT(score) OVER () totalscores
FROM salesdb.customers; -- it did ignore the NULL


-- Data quality ISSUE
/*
1- duplicates, check the data model.
*/

SELECT
	orderid,
    COUNT(*) OVER (PARTITION BY orderid ) checkPK -- it should all be 1.
FROM salesdb.orders;



SELECT * ,
	COUNT(*) OVER (PARTITION BY orderid) AS checkPK -- we non-one in our column too
    -- we have duplicates.
FROM salesdb.orders_archive;



-- only duplicates.
SELECT *
FROM (
SELECT * ,
	COUNT(*) OVER (PARTITION BY orderid) AS checkPK -- we non-one in our column too
    -- we have duplicates.
FROM salesdb.orders_archive
)t WHERE checkPK > 1;


/* SUM function
-- COMPARISION ANALYSIS.
-- Part to whole analysis
*/

SELECT 
    orderid,
    orderdate,
    sales,
    productid,
	SUM(sales) OVER () AS TotalSales,
    SUM(sales) OVER (PARTITION BY productid) AS TotalSalesByProduct
FROM salesdb.orders;


-- find the percentage contribution of each product to totalsales.

SELECT 
	customerid,
    productid,
    SUM(sales) OVER () AS TotalSales,
    SUM(sales) OVER (PARTITION BY productid) AS TotalSalesByProduct,
	SUM(sales) OVER (PARTITION BY productid) / SUM(sales) OVER () * 100 AS PercentageByProduct
FROM salesdb.orders;


/* AVG function
be careful with the nulls 
- group wise analysis
*/
USE salesdb;

SELECT 
	orderid,
    orderdate,
    sales,
    AVG(sales) OVER () AS AvgSales,
    AVG(sales) OVER (PARTITION BY productid) AS AvgPr
FROM salesdb.orders;



SELECT
	customerid,
    lastname,
    score,
    AVG(COALESCE(score, 0)) OVER ()  AS AvgScore
FROM customers;

-- WHERE sales >  AVG(COALESCE(sales, 0)) ; we cannot use WHERE WITH WINDOW FUNCTION 
-- subqueries.
SELECT * 
FROM(
	SELECT
		customerid,
		sales,
		AVG(COALESCE(sales, 0)) OVER ()  AS Avgales
	FROM orders
)t WHERE sales > Avgales ;



/* MIN/MAX function
be careful with the nulls 
- group wise analysis
*/


SELECT 
	orderid,
    orderdate,
    sales,
    MAX(sales) OVER () AS MAXsales,
	MIN(sales) OVER () AS MINsales,
	MAX(sales) OVER (PARTITION BY productid) AS MAXsalesByProduct,
	MIN(sales) OVER (PARTITION BY productid) AS MINsalesByProduct
FROM orders;

-- show the employees with the highest salaries
-- you cannot use WHERE with window function 
-- the way you can aggregate is to use subqueries.
SELECT 
	*
FROM(
	SELECT 	
		*,
		MAX(salary) OVER () HighestSalary
	FROM employees
)t WHERE salary = HighestSalary;




SELECT 
	orderid,
    orderdate,
    sales,
    MAX(sales) OVER () AS MAXsales,
	MIN(sales) OVER () AS MINsales,
	MAX(sales) OVER (PARTITION BY productid) AS MAXsalesByProduct,
	MIN(sales) OVER (PARTITION BY productid) AS MINsalesByProduct,
    sales - MIN(sales) OVER () devationFromMin,
	MAX(sales) OVER() - sales devationFromMax
FROM orders;



/*
RUNNING TOTAL: everything from begging to end
ROLLING/SHIFTING TOTAL: specific time window
historical analysis

analysis over-time

the difference between these two are the FRAME clause that they use.
video number 109
it is like moving average in Time Series.
*/
USE salesdb;


SELECT 
	orderid,
    orderdate,
    productid,
    sales,
-- 	AVG(sales) OVER (PARTITION BY productid ORDER BY BETWEEN 2 PRECEDING AND CURRENT ROW )
	AVG(sales) OVER (PARTITION BY productid) AS AvgByProduct,
    AVG(sales) OVER (PARTITION BY productid ORDER BY orderdate ASC) AS MovingAvg
FROM orders;



SELECT 
	orderid,
    orderdate,
    productid,
    sales,
-- 	AVG(sales) OVER (PARTITION BY productid ORDER BY BETWEEN 2 PRECEDING AND CURRENT ROW )
	AVG(sales) OVER (PARTITION BY productid) AS AvgByProduct,
    AVG(sales) OVER (PARTITION BY productid ORDER BY orderdate ASC) AS MovingAvg,
     AVG(sales) OVER (PARTITION BY productid ORDER BY orderdate ASC ROWS BETWEEN CURRENT ROW AND 1 FOLLOWING) AS RollingAvg
FROM orders;

-- OVERALL TOTAL
-- TOTAL PER GROUP
-- RUNNING TOTAL
-- ROLLING TOTAL





/*
RANK FUNCTIONS
- integer-based ranking [Discrete]
	- ROW_NUMBER()
    - RANK()
    - DENSE_RANK()
    - NTILE ()
- percentage-based ranking [continuous] (find top 20% products #Distribution Analysis)
	- CUME_DIST()
    - PERCENT_RANK()

*/

# ROW NUMBER:


SELECT 
	orderid,
    orderdate,
    sales,
    ROW_NUMBER() OVER (ORDER BY sales DESC) AS SalesOrdered,
    -- this function is more used than other ones.
    RANK() OVER (ORDER BY sales DESC) AS SalesRankOrdered,
    -- the difference between row_number and rank is that 
    -- it will get the same rank when the numbers are equal.
    -- it will skip some.
    DENSE_RANK() OVER (ORDER BY sales DESC) AS SalesDENSE_RANKOrdered
    -- the point of DENSE_RANK is that it will, leave the gaps between 
    -- the ranks. and we have 1,2,2 if it was in RANK it would be 4 and in DENSE_RANK it will be 3
    
    
FROM salesdb.orders;
-- ROW_NUMBER USE CASES.
# TOP N-ANAlYSIS
SELECT *
FROM (
	SELECT 
		orderid,
		productid,
		orderdate,
		sales,
		ROW_NUMBER() OVER (PARTITION BY productid ORDER BY sales DESC) AS RankedByProduct
		
	FROM salesdb.orders
)t WHERE RankedByProduct = 1;


# BOTTOM N-ANAlYSIS

SELECT 
	DISTINCT customerid,
	SalesByCustomer
FROM(
	SELECT 
		customerid,
		sales,
		SUM(sales) OVER(PARTITION BY customerid) AS SalesByCustomer
		
	FROM salesdb.orders
)t ORDER BY SalesByCustomer ASC;

-- or
SELECT *
FROM(
	SELECT 
		customerid,
		SUM(sales) AS totalsales,
		ROW_NUMBER() OVER (ORDER BY SUM(sales)) AS RankCustomers
	FROM salesdb.orders
	GROUP BY customerid
)t WHERE RankCustomers <= 2;


# PAGINATING 

# ASSIGN UNIQUE IDs
USE salesdb;

SELECT 
	* , 
    ROW_NUMBER() OVER (ORDER BY orderid) AS ID

FROM orders_archive;



# DUPLICATES
-- identify the duplicates and delete them
SELECT * 
FROM (
	SELECT 
		*,
		ROW_NUMBER() OVER (PARTITION BY orderid ORDER BY creationtime DESC) AS rn
		
	FROM orders_archive
)t WHERE rn = 1;




# CUME_DIST
# cumulative distribution

# PERCENT RANK video number 121


-- find the products that fall within the highest 40% of prices

SELECT *,
	CONCAT(DistRank,'%') AS DistRankPer
FROM(
	SELECT 
		product,
		price,
		CUME_DIST() OVER (ORDER BY price) AS DistRank
	FROM products
)t WHERE DistRank <= 0.4;


# NTILE : Buckets.
/*
bucketSize = numberOfRows / numberOfBuckets
it will divide the data into equal size buckets.
Larger bucket comes first
*/

SELECT 
	orderid,
    sales,
    NTILE(3) OVER(ORDER BY sales DESC) AS threeBucket,
    NTILE(2) OVER(ORDER BY sales DESC) AS threeBucket
FROM orders;


-- USE CASES:
# Data Segmentation
## data analytics
-- Segment all orders into 3 categories
-- High, medium , low

SELECT *
FROM orders;

SELECT *,
	CASE
		WHEN Segmentation = 1 THEN 'high'
		WHEN Segmentation = 2 THEN 'medium'
		WHEN Segmentation = 3 THEN 'low'
    END AS salesSegmentation
FROM(
	SELECT 
		orderid,
		sales,
		NTILE(3) OVER(ORDER BY sales DESC) AS Segmentation
	FROM orders
)t ;


# Load Balancing
-- divide the orders into two groups to better export the data
SELECT 
	*,
	NTILE(2) OVER(ORDER BY orderid) AS buckets
FROM orders;




-- Value Window Function:
/*
YOU MUST USE ORDER BY FOR ALL OF THEM 
(because it don't know, what is the next or the previous row)
LAG:
	get the last value.
     access the previous row from the function.
	
LEAD:
	get the next value.
    access the next row from the function.

FIRST_VALUE:
	get the first month value
    
LAST_VALUE:
	get the last month value
    frame clause must be used.
    
-you can do time series analysis

YoY: long term
MoM: short term
    
*/

-- MoM 
USE salesdb;

SELECT DISTINCT 
	MonthOfYear,
	SumByMonth,
	LAG(SumByMonth) OVER (ORDER BY MonthOfYear) AS previous_sales
FROM(
SELECT 
	orderdate,
	sales,
    MONTH(orderdate) AS MonthOfYear,
    SUM(sales) OVER(PARTITION BY MONTH(orderdate)) AS SumByMonth

FROM orders
)t ;


---- 

SELECT *,
	SumOfSales - previous_sales AS MoM_change,
    CONCAT(ROUND((SumOfSales - previous_sales)/previous_sales * 100) , '%') AS per_change
FROM(
	SELECT 
		 MONTH(orderdate) AS MonthOfYear,
		 SUM(sales) AS SumOfSales,
		LAG( SUM(sales)) OVER (ORDER BY MONTH(orderdate)) AS previous_sales
	FROM orders
	GROUP BY MONTH(orderdate)
)t;


-- Customer Retention Analysis
SELECT
	customerid,
	AVG(DaysUntilNextOrder) AvgDays,
    RANK() OVER(ORDER BY COALESCE(AVG(DaysUntilNextOrder) , 9999999)) AS RankAvg
FROM(
	SELECT 
		customerid,
		orderdate AS CurrentDate,
		sales,
		LEAD(orderdate ) OVER (PARTITION BY customerid ORDER BY orderdate) AS NextOrder,
		ABS(DATEDIFF(orderdate , LEAD(orderdate ) OVER (PARTITION BY customerid ORDER BY orderdate))) AS DaysUntilNextOrder
	FROM orders
)t
GROUP BY customerid;


-- 

SELECT *
FROM orders;



SELECT 
	*,
	AVG(day2ship) OVER(PARTITION BY MONTH(orderdate) )
FROM(
	SELECT 
		customerid,
		orderdate,
		shipdate,
		DATEDIFF(shipdate , orderdate) AS day2ship
	FROM orders
)t;



SELECT
	MONTH(orderdate) AS OrderDate,
    AVG(DATEDIFF(shipdate , orderdate)) AS AvgDays
FROM orders
GROUP BY MONTH(orderdate);



-- video 128 the last part is about time gap analysis.
-- time gap analysis
SELECT
	orderid,
    orderdate AS currentDate,
    LAG(orderdate) OVER(ORDER BY orderdate) AS pre_date,
    DATEDIFF(orderdate , LAG(orderdate) OVER(ORDER BY orderdate)) AS nr_date
FROM orders;

-- first and last value.
/*
the first value Frame works but for 
last value we should customize our frame clause.
*/

-- find the highest and lowest sales for each product

SELECT
	DISTINCT productid,
    sales,
    FIRST_VALUE(sales) OVER (PARTITION BY productid ORDER BY sales ASC) AS lowestSale,
	LAST_VALUE(sales) OVER (PARTITION BY productid ORDER BY sales ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING ) AS highestSale,
    FIRST_VALUE(sales) OVER (PARTITION BY productid ORDER BY sales DESC) AS highestSale2,
    MIN(sales) OVER (PARTITION BY productid) AS lowestSale2,
	MAX(sales) OVER (PARTITION BY productid) AS highestSale3 
FROM orders;



-- find the difference between the current sales and the lowest sales
SELECT
	*, 
	sales-lowestSale AS diff
FROM(
	SELECT
		DISTINCT productid,
		sales,
		FIRST_VALUE(sales) OVER (PARTITION BY productid ORDER BY sales ASC) AS lowestSale,
		LAST_VALUE(sales) OVER (PARTITION BY productid ORDER BY sales ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING ) AS highestSale
	FROM orders
)t;




# Subqueries
/*
it will break our complex code.
we can use 
- CTE
- Subqueries


*/

-- the structure of the database.
USE salesdb;
SELECT 
	DISTINCT 
FROM INFORMATION_SCHEMA.COLUMNS;



SELECT 
	AVG(sales)
FROM orders;

SELECT 
	*
FROM(
	SELECT 
		productid,
		price,
		AVG(price) OVER ()  AS AvgPrice
	FROM products
) AS f
WHERE f.price > f.AvgPrice;



SELECT
	*,
	RANK () OVER (ORDER BY f.sales DESC) AS ranked
FROM(
	SELECT 
		customerid,
		SUM(sales) AS sales
	FROM orders
	GROUP BY customerid
)AS f;



SELECT
	productid,
    product,
    price,
	(SELECT COUNT(*) FROM orders) AS TotalOrders
FROM products;



SELECT 
	c.*,
    o.Totalorder
FROM customers AS c
LEFT JOIN (
	SELECT 
		customerid,
		COUNT(*) AS TotalOrder
	FROM orders AS o
	GROUP BY customerid
) AS o
ON c.customerid = o.customerid;




SELECT 
	productid,
    price
FROM products
WHERE price > (SELECT AVG(price) FROM products);



SELECT *
FROM orders
WHERE customerid IN 
	(SELECT customerid FROM customers WHERE country = 'Germany');

SELECT 
	customerid 
FROM customers 
WHERE country = 'Germany';


SELECT *
FROM orders
WHERE customerid NOT IN 
	(SELECT customerid FROM customers WHERE country = 'Germany');
    

SELECT 
	employeeid,
    firstname,
    salary
FROM employees
WHERE gender = 'F'
AND salary > ANY (SELECT salary FROM employees WHERE gender = 'M'); 

    
    
SELECT 
    salary
FROM employees
WHERE gender = 'M'; 


SELECT
	c.*,
    (SELECT COUNT(*) FROM orders AS o WHERE o.customerid = c.customerid) AS TotalSales
FROM customers AS c;

SELECT COUNT(*) FROM orders;


SELECT *
FROM orders AS o
WHERE EXISTS (
		SELECT 1
		FROM customers AS c
		WHERE country = 'Germany'
        AND c.customerid = o.customerid
);




SELECT *
FROM orders AS o
WHERE NOT EXISTS (
		SELECT 1
		FROM customers AS c
		WHERE country = 'Germany'
        AND c.customerid = o.customerid
);



/*
Common table Expression:
are ways to orginize and sort you commands
it is same as subqueries.



SELECT *
FROM orders;

SELECT 
	customerid,
    LAST(orderdate) OVER (PARTITION BY customerid) AS LastOrderDate
FROM orders;


SELECT 
	customerid,
	MAX(orderdate) AS maxOrder
FROM orders
GROUP BY customerid

*/

-- find total sales per customer:
USE salesdb;
-- WITH sales AS (
--     SELECT *
--     FROM orders);


WITH cte_TotalSales AS 
(
	SELECT 
		customerid,
		SUM(sales)AS totalSales
	FROM orders
	GROUP BY customerid
)
, cte_LastOrderDate As 
( -- find the last order of each customer.
	SELECT 
		customerid,
        MAX(orderdate) AS LastOrder
	FROM orders
    GROUP BY customerid
)
-- rank customers based on total sales per customers
, cte_rankCustomers AS
(
	SELECT 
		customerid,
        RANK () OVER(ORDER BY totalSales DESC) AS customerRank
    FROM cte_TotalSales 
)
-- Segment the customer based on their totalsales.
, cte_segments AS
(
SELECT 
	customerid,
    CASE WHEN totalSales > 100 THEN 'High'
		 WHEN totalSales > 50 THEN 'Medium'
         ELSE 'Low'
	END AS customerSegment
FROM cte_TotalSales 
)
-- MAIN query
SELECT 
	c.customerid,
	c.firstname,
    c.lastname,
    cts.totalSales,
    ctl.LastOrder,
    ctr.customerRank,
    ctg.customerSegment
    
FROM customers AS c

LEFT JOIN cte_TotalSales AS cts
ON cts.customerid = c.customerid

LEFT JOIN cte_LastOrderDate AS ctl
ON ctl.customerid = c.customerid

LEFT JOIN  cte_rankCustomers AS ctr
ON ctr.customerid = c.customerid

LEFT JOIN cte_segments AS ctg
ON ctg.customerid = c.customerid;




-- generate a sequence of numbers from 1 to 20
-- anchor query: initial step
WITH Series AS (
	SELECT 
		1 AS Mynumber
	UNION ALL 
    -- the loop logic
    SELECT 
		Mynumber + 1
    FROM Series
    WHERE Mynumber < 20
)
-- main query
SELECT *
FROM Series;


-- anchor query
WITH cte_emp_hie AS 
(
SELECT 	
	firstname,
    lastname,
    managerid,
    1 AS Level
FROM employees
WHERE managerid = NULL

UNION ALL

SELECT 
	e.firstname,
    e.lastname,
    e.managerid,
    2 AS Level
FROM employees as e

INNER JOIN cte_emp_hie AS ceh
ON e.managerid = ceh.employeeid

)
SELECT *
FROM cte_emp_hie;







