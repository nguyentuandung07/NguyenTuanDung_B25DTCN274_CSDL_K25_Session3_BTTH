CREATE DATABASE Session03_BTTH;

USE Session03_BTTH;

CREATE TABLE products (
    product_id VARCHAR(10) PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    size VARCHAR(10),
    price DECIMAL(10, 2) CHECK (price >= 0)
);

INSERT INTO
    products (
        product_id,
        product_name,
        size,
        price
    )
VALUES (
        'P01',
        'Áo sơ mi trắng',
        'L',
        250000
    ),
    (
        'P02',
        'Quần Jean xanh',
        'M',
        450000
    ),
    (
        'P03',
        'Áo thun Basic',
        'XL',
        150000
    ),
    (
        'P04',
        'Áo hoodie',
        NULL,
        -200000
    );

UPDATE products SET price = 400000 WHERE product_id = 'P02';

UPDATE products SET price = price * 1.10;

DELETE FROM products WHERE product_id = 'P03';

SELECT * FROM products;

SELECT product_name, size FROM products;

SELECT * FROM products WHERE price > 300000;