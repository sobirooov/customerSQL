CREATE TABLE customers (
                           id SERIAL PRIMARY KEY,
                           name VARCHAR(150) NOT NULL,
                           email VARCHAR(150) UNIQUE NOT NULL
);

CREATE TABLE orders (
                        id INT PRIMARY KEY,
                        customers_id INT,
                        order_date DATE,
                        total_amount INT,
                        FOREIGN KEY (customers_id) REFERENCES customers(id)
);

CREATE SEQUENCE orders_seq
    START 1
    INCREMENT 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;

ALTER TABLE orders
    ALTER COLUMN id SET DEFAULT nextval('orders_seq');

