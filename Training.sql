/* 
the 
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


















