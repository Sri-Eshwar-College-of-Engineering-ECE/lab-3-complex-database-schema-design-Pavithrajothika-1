-- USERS
CREATE TABLE IF NOT EXISTS users (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100) UNIQUE NOT NULL
);

-- PRODUCTS (JSONB)
CREATE TABLE IF NOT EXISTS products (
    id SERIAL PRIMARY KEY,
    name VARCHAR(200),
    price NUMERIC(10,2),
    attributes JSONB
);

-- ORDERS
CREATE TABLE IF NOT EXISTS orders (
    id SERIAL PRIMARY KEY,
    user_id INT REFERENCES users(id),
    total_amount NUMERIC(10,2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


CREATE INDEX idx_user_id ON orders(user_id);
CREATE INDEX idx_created_at ON orders(created_at);
CREATE INDEX idx_user_date ON orders(user_id, created_at);

INSERT INTO users (name, email)
VALUES ('Pavi', 'pavi@gmail.com');

SELECT * FROM users;

INSERT INTO products (name, price, attributes)
VALUES (
  'Mobile',
  15000,
  '{"brand": "Samsung", "ram": "8GB", "storage": "128GB"}'
);
SELECT * FROM products
WHERE attributes->>'brand' = 'Samsung';

INSERT INTO orders (user_id, total_amount)
VALUES (1, 15000);


SELECT * FROM users;
SELECT * FROM products;
SELECT * FROM orders;