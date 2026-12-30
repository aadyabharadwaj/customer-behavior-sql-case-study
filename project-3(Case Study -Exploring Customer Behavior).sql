Create database Project_3
Use Project_3

CREATE TABLE product (
    product_id      INT             NOT NULL PRIMARY KEY,
    product_name    VARCHAR(100)    NOT NULL,
    price           INT             NOT NULL
);
CREATE TABLE GOLDUSERS_SIGNUP (
    userid          INT             NOT NULL PRIMARY KEY,
    signup_date     DATE            NOT NULL
);
CREATE TABLE user_name (
    userid          INT             NOT NULL PRIMARY KEY,
    Names           VARCHAR(100)    NOT NULL,
    CONSTRAINT fk_user_name_users FOREIGN KEY (userid) REFERENCES dbo.users(userid)
);



INSERT INTO product (product_id, product_name, price) VALUES
(1,  'Dal Makhani',    160),
(2,  'Shahi Paneer',   170),
(3,  'Butter Chicken', 340),
(4,  'Aloo Gobi',      150),
(5,  'Chole Bhature',  100),
(6,  'Fish Curry',     380),
(7,  'Chicken Tikka',  300),
(8,  'Mutton Biryani', 450),
(9,  'Veg Pulao',      200),
(10, 'Mango Lassi',    80),
(11, 'Gulab Jamun',    100);


INSERT INTO GOLDUSERS_SIGNUP(userid, signup_date) VALUES
(1,  '2014-09-02'),
(2,  '2015-01-15'),
(3,  '2014-04-11'),
(4,  '2015-11-17'),
(10, '2016-01-02'),
(9,  '2016-01-02'),
(7,  '2013-04-02'),
(8,  '2013-12-15'),
(5,  '2015-09-08'),
(6,  '2014-07-13');

INSERT INTO user_name (userid, Names) VALUES
(1,  'Anshul'),
(2,  'Rohan'),
(3,  'Shreya'),
(4,  'Priya'),
(5,  'Aryan'),
(6,  'Sara'),
(7,  'Sahil'),
(8,  'Tanvi'),
(9,  'Ritika'),
(10, 'Gaurav');

CREATE TABLE Sales (
    userid INT,
    created_date DATE,
    product_id INT
);
INSERT INTO Sales (userid, created_date, product_id) VALUES
(1, '2017-04-19', 2),
(3, '2019-12-18', 1),
(2, '2020-07-20', 3),
(1, '2019-10-23', 2),
(1, '2018-03-19', 3),
(3, '2016-12-20', 2),
(1, '2016-11-09', 1),
(1, '2016-05-20', 3),
(2, '2017-09-24', 1),
(1, '2017-03-11', 2),
(1, '2016-03-11', 1),
(3, '2016-11-10', 1),
(3, '2017-12-07', 2),
(3, '2016-12-15', 2),
(2, '2017-11-08', 2),
(2, '2018-09-10', 3),
(4, '2019-05-01', 1),
(5, '2018-11-23', 3),
(6, '2017-06-30', 9),
(7, '2018-08-12', 8),
(8, '2019-03-19', 7),
(9, '2017-12-04', 6),
(10, '2018-09-22', 2),
(4, '2020-08-17', 1),
(5, '2017-05-12', 10),
(6, '2014-01-27', 11),
(7, '2014-04-02', 7),
(8, '2020-12-15', 8),
(9, '2017-09-08', 8);

SELECT p.product_name, COUNT(s.product_id) units_sold, COUNT(s.product_id) * p.price total_revenue FROM sales s
JOIN product p ON s.product_id = p.product_id
GROUP BY p.product_name, p.price
ORDER BY total_revenue DESC

SELECT TOP 3 p.product_name, COUNT(s.product_id) * p.price total_revenue FROM sales s
JOIN product p ON s.product_id = p.product_id
GROUP BY p.product_name, p.price
ORDER BY total_revenue DESC

SELECT COUNT(*) AS gold_member_count FROM goldusers_signup

SELECT SUM(p.price) AS total_gold_revenue FROM sales s
JOIN product p          ON s.product_id = p.product_id
JOIN goldusers_signup g ON s.userid = g.userid

SELECT g.userid, CASE WHEN g.userid IS NULL THEN 'Non-Gold' ELSE 'Gold' END AS segment, SUM(p.price) revenue
FROM sales s
JOIN product p ON s.product_id = p.product_id
LEFT JOIN goldusers_signup g ON s.userid = g.userid
GROUP BY CASE WHEN g.userid IS NULL THEN 'Non-Gold' ELSE 'Gold' END

SELECT u.Names, g.gold_signup_date, DATEDIFF(DAY, g.gold_signup_date, GETDATE()) days_as_gold FROM goldusers_signup g
JOIN user_name u ON g.userid = u.userid
ORDER BY days_as_gold DESC

SELECT TOP 1 p.product_name, COUNT(*) AS times_ordered FROM sales s
JOIN goldusers_signup g ON s.userid = g.userid
JOIN product p ON s.product_id = p.product_id
GROUP BY p.product_name ORDER BY times_ordered DESC 

SELECT YEAR(s.created_date) sale_year, SUM(p.price) total_revenue
FROM sales s
JOIN product p ON s.product_id = p.product_id
GROUP BY YEAR(s.created_date) ORDER BY sale_year


WITH yearly AS (
  SELECT YEAR(s.created_date) AS sale_year, SUM(p.price) AS revenue
  FROM sales s JOIN product p ON s.product_id = p.product_id
  GROUP BY YEAR(s.created_date)
)
SELECT sale_year, revenue,
       LAG(revenue) OVER (ORDER BY sale_year) AS prev_year,
       CAST((revenue - LAG(revenue) OVER (ORDER BY sale_year)) * 100.0
         / NULLIF(LAG(revenue) OVER (ORDER BY sale_year),0) AS DECIMAL(10,2)) AS pct_change
FROM yearly ORDER BY sale_year




SELECT
(SELECT COUNT(*) FROM goldusers_signup) gold_users, (SELECT COUNT(*) FROM users) total_users, CAST((SELECT COUNT(*) FROM goldusers_signup) * 100.0/ (SELECT COUNT(*) FROM users) AS DECIMAL(5,2)) pct_gold



SELECT u.Names, SUM(p.price) total_spent
FROM sales s
JOIN product p   ON s.product_id = p.product_id
JOIN user_name u ON s.userid = u.userid
GROUP BY u.Names ORDER BY total_spent DESC



SELECT u.Names, COUNT(*) AS visit_count FROM sales s
JOIN user_name u ON s.userid = u.userid
GROUP BY u.Names ORDER BY visit_count DESC

SELECT u.Names, MIN(s.created_date) first_order_date FROM sales s
JOIN user_name u ON s.userid = u.userid
GROUP BY u.Names ORDER BY first_order_date


SELECT TOP 1 p.product_name, COUNT(*) times_purchased
FROM sales s
JOIN product p ON s.product_id = p.product_id
GROUP BY p.product_name ORDER BY times_purchased DESC

WITH item_counts AS (
  SELECT s.userid, p.product_name, COUNT(*) AS cnt,
         RANK() OVER (PARTITION BY s.userid ORDER BY COUNT(*) DESC) AS rnk
  FROM sales s JOIN product p ON s.product_id = p.product_id
  GROUP BY s.userid, p.product_name
)
SELECT u.Names, i.product_name, i.cnt
FROM item_counts i JOIN user_name u ON i.userid = u.userid
WHERE i.rnk = 1 ORDER BY u.Names


WITH ranked AS (
  SELECT s.userid, s.product_id, s.created_date,
    ROW_NUMBER() OVER (PARTITION BY s.userid ORDER BY s.created_date) AS rn
  FROM sales s JOIN goldusers_signup g ON s.userid = g.userid
  WHERE s.created_date >= g.gold_signup_date
)
SELECT u.Names, p.product_name, r.created_date FROM ranked r
JOIN product p   ON r.product_id = p.product_id
JOIN user_name u ON r.userid = u.userid
WHERE r.rn = 1



WITH ranked AS (
  SELECT s.userid, s.product_id, s.created_date,
    ROW_NUMBER() OVER (PARTITION BY s.userid ORDER BY s.created_date DESC) AS rn
  FROM sales s JOIN goldusers_signup g ON s.userid = g.userid
  WHERE s.created_date < g.gold_signup_date
)
SELECT u.Names, p.product_name, r.created_date
FROM ranked r
JOIN product p   ON r.product_id = p.product_id
JOIN user_name u ON r.userid = u.userid
WHERE r.rn = 1



SELECT u.Names,
       COUNT(s.product_id) AS orders_before_gold,
       SUM(p.price)        AS amount_spent_before_gold
FROM sales s
JOIN goldusers_signup g ON s.userid = g.userid
JOIN product p          ON s.product_id = p.product_id
JOIN user_name u        ON s.userid = u.userid
WHERE s.created_date < g.gold_signup_date
GROUP BY u.Names ORDER BY amount_spent_before_gold DESC;




SELECT u.Names, p.product_name, s.created_date,
  CASE WHEN g.userid IS NOT NULL AND s.created_date >= g.gold_signup_date
    THEN CAST(RANK() OVER (PARTITION BY s.userid
      ORDER BY CASE WHEN s.created_date >= g.gold_signup_date
               THEN s.created_date END) AS VARCHAR(10))
    ELSE 'na' END AS gold_transaction_rank
FROM sales s
JOIN user_name u          ON s.userid = u.userid
JOIN product p             ON s.product_id = p.product_id
LEFT JOIN goldusers_signup g ON s.userid = g.userid
ORDER BY u.Names, s.created_date













