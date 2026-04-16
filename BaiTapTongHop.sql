CREATE DATABASE db_sanpham;
USE db_sanpham;

CREATE TABLE products (
	product_id VARCHAR(10) PRIMARY KEY,
    product_name VARCHAR(80) NOT NULL,
    product_size VARCHAR(2) CHECK(product_size IN ("L", "M", "XL", "NULL")),
    product_price DECIMAL(10, 2) NOT NULL 
);

drop DATABASE db_sanpham;

INSERT INTO products (product_id, product_name, product_size, product_price)
VALUES 
	("P01", "Áo sơ mi trắng", "L", 250000),
	("P02", "Quần Jean xanh", "M", 450000),
	("P03", "Áo thun Basic", "XL", 150000),
	("P04", "Áo hoodie", NULL, -200000);
    
-- SELECT * FROM products;

UPDATE products
SET product_price = 400000
WHERE product_id = "P02";

UPDATE products
SET product_price = product_price * 1.1;

DELETE FROM products
WHERE product_id = "P03";