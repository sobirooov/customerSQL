INSERT INTO customers (name, email)
VALUES
    ('Jasur Karimov', 'jasur@example.com'),
    ('Malika Qodirova', 'malika@example.com'),
    ('Aziz Abduvohidov', 'aziz@example.com');

INSERT INTO orders (customers_id, order_date, total_amount)
VALUES
    (1, '2025-01-10', 100000),
    (2, '2025-01-11', 230000),
    (3, '2025-01-12', 90000),
    (1, '2025-01-13', 150000),
    (2, '2025-01-14', 120000),
    (3, '2025-01-15', 75000),
    (1, '2025-01-16', 200000),
    (2, '2025-01-17', 50000),
    (3, '2025-01-18', 180000),
    (1, '2025-01-19', 130000),
    (2, '2025-01-20', 90000),
    (3, '2025-01-21', 110000),
    (1, '2025-01-22', 175000),
    (2, '2025-01-23', 145000),
    (3, '2025-01-24', 95000);
