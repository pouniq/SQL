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



# Calculation
# String Extraction

 











