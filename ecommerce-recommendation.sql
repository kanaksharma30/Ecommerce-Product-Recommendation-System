CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    join_date DATE
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date DATE,
    total_amount DECIMAL(10,2)
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT,
    unit_price DECIMAL(10,2)
);

INSERT INTO customers
(customer_id,name,email,join_date)
VALUES
(1,'Rahul Sharma','rahul@gmail.com','2025-01-10'),
(2,'Priya Singh','priya@gmail.com','2025-02-15'),
(3,'Amit Verma','amit@gmail.com','2025-03-20'),
(4,'Sneha Gupta','sneha@gmail.com','2025-04-10'),
(5,'Rohan Kumar','rohan@gmail.com','2025-05-01');

INSERT INTO products
(product_id,name,category,price)
VALUES
(1,'Laptop','Electronics',50000),
(2,'Mouse','Electronics',800),
(3,'Keyboard','Electronics',1500),
(4,'Headphones','Electronics',2000),
(5,'Monitor','Electronics',12000),
(6,'Printer','Electronics',9000),
(7,'USB Drive','Accessories',700),
(8,'Webcam','Accessories',2500);

INSERT INTO orders
(order_id,customer_id,order_date,total_amount)
VALUES
(1,1,'2026-06-01',52300),
(2,2,'2026-06-02',53800),
(3,3,'2026-06-03',14500),
(4,4,'2026-06-04',51500),
(5,5,'2026-06-05',52000);

INSERT INTO order_items
(order_item_id,order_id,product_id,quantity,unit_price)
VALUES

(1,1,1,1,50000),
(2,1,2,1,800),
(3,1,3,1,1500),

(4,2,1,1,50000),
(5,2,2,1,800),
(6,2,4,1,2000),

(7,3,5,1,12000),
(8,3,2,1,800),
(9,3,7,1,700),

(10,4,1,1,50000),
(11,4,3,1,1500),

(12,5,1,1,50000),
(13,5,2,1,800),
(14,5,8,1,2500);

SELECT * FROM customers;
SELECT * FROM products;
SELECT * FROM orders;
SELECT * FROM order_items;

SELECT
p1.name AS product_1,
p2.name AS product_2,
COUNT(*) AS times_bought_together
FROM order_items oi1
JOIN order_items oi2
ON oi1.order_id = oi2.order_id
AND oi1.product_id < oi2.product_id
JOIN products p1
ON oi1.product_id = p1.product_id
JOIN products p2
ON oi2.product_id = p2.product_id
GROUP BY p1.name,p2.name
ORDER BY times_bought_together DESC
LIMIT 10;


SELECT DISTINCT c.name
FROM customers c
JOIN orders o
ON c.customer_id=o.customer_id
JOIN order_items oi
ON o.order_id=oi.order_id
WHERE oi.product_id=1

AND c.customer_id NOT IN
(
SELECT c.customer_id
FROM customers c
JOIN orders o
ON c.customer_id=o.customer_id
JOIN order_items oi
ON o.order_id=oi.order_id
WHERE oi.product_id=2
);


SELECT *
FROM
(
SELECT
p1.name AS product,
p2.name AS co_product,
COUNT(*) AS frequency,

ROW_NUMBER() OVER
(
PARTITION BY p1.name
ORDER BY COUNT(*) DESC
) AS rank_no

FROM order_items oi1

JOIN order_items oi2
ON oi1.order_id=oi2.order_id
AND oi1.product_id<>oi2.product_id

JOIN products p1
ON oi1.product_id=p1.product_id

JOIN products p2
ON oi2.product_id=p2.product_id

GROUP BY p1.name,p2.name
) t

WHERE rank_no<=3;



SELECT
c.name,
AVG(o.total_amount) AS average_order_value

FROM customers c

JOIN orders o
ON c.customer_id=o.customer_id

GROUP BY c.name;


SELECT p.name

FROM products p

WHERE p.product_id NOT IN
(
SELECT DISTINCT oi.product_id

FROM order_items oi

JOIN orders o
ON oi.order_id=o.order_id

WHERE o.order_date >= CURRENT_DATE - INTERVAL '6 months'
);


CREATE TABLE product_affinity (
    product_a INT,
    product_b INT,
    score INT
);


CREATE OR REPLACE FUNCTION update_affinity()
RETURNS VOID
AS
$$
BEGIN

DELETE FROM product_affinity;

INSERT INTO product_affinity

SELECT
oi1.product_id,
oi2.product_id,
COUNT(*)

FROM order_items oi1

JOIN order_items oi2
ON oi1.order_id=oi2.order_id
AND oi1.product_id<oi2.product_id

GROUP BY oi1.product_id,oi2.product_id;

END;
$$
LANGUAGE plpgsql;


SELECT update_affinity();



CREATE OR REPLACE FUNCTION update_order_total()
RETURNS TRIGGER
AS
$$
BEGIN

UPDATE orders

SET total_amount=
(
SELECT
SUM(quantity*unit_price)

FROM order_items

WHERE order_id=NEW.order_id
)

WHERE order_id=NEW.order_id;

RETURN NEW;

END;
$$
LANGUAGE plpgsql;
CREATE TRIGGER trg_update_total

AFTER INSERT

ON order_items

FOR EACH ROW

EXECUTE FUNCTION update_order_total();