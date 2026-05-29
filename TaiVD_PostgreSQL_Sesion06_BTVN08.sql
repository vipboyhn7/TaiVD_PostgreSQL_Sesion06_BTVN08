CREATE DATABASE session06;

CREATE SCHEMA btvn08;

set search_path to btvn08;


CREATE TABLE Customer
(
    id   SERIAL PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE Orders
(
    id           SERIAL PRIMARY KEY,
    customer_id  INT,
    order_date   DATE,
    total_amount NUMERIC(10, 2)
);


INSERT INTO Customer (id, name)
VALUES (101, 'Nguyễn Văn Hưng'),
       (102, 'Trần Thị Lan'),
       (103, 'Lê Quốc Bảo'),
       (104, 'Phạm Minh Khang'),
       (105, 'Hoàng Thị Thanh'),
       (106, 'Vũ Quang Sáng'),
       (107, 'Đặng Hữu Phước'),
       (108, 'Bùi Bích Ngọc');
Î

INSERT INTO Orders (customer_id, order_date, total_amount)
VALUES (101, '2024-05-10', 15000000.00),
       (102, '2024-11-20', 20000000.00),
       (103, '2025-02-15', 30000000.00),
       (104, '2025-08-22', 25000000.00),
       (105, '2026-01-05', 40000000.00),
       (106, '2026-03-10', 12000000.00),
       (101, '2026-05-01', 5000000.00);


--1.Hiển thị tên khách hàng và tổng tiền đã mua, sắp xếp theo tổng tiền giảm dần
SELECT c.name              AS customer_name,
       SUM(o.total_amount) AS total_spent
FROM Customer c
         JOIN Orders o ON c.id = o.customer_id
GROUP BY c.id, c.name
ORDER BY total_spent DESC;

--2.Tìm khách hàng có tổng chi tiêu cao nhất (dùng Subquery với MAX)
SELECT c.name              AS customer_name,
       SUM(o.total_amount) AS total_spent
FROM Customer c
         JOIN Orders o ON c.id = o.customer_id
GROUP BY c.id, c.name
HAVING SUM(o.total_amount) = (SELECT MAX(spent)
                              FROM (SELECT SUM(total_amount) AS spent
                                    FROM Orders
                                    GROUP BY customer_id) AS max_subquery);

--3.Liệt kê khách hàng chưa từng mua hàng (LEFT JOIN + IS NULL)
SELECT c.name AS customer_name
FROM Customer c
         LEFT JOIN Orders o ON c.id = o.customer_id
WHERE o.id IS NULL;

--4.Hiển thị khách hàng có tổng chi tiêu > trung bình của toàn bộ khách hàng (dùng Subquery trong HAVING)
SELECT c.name              AS customer_name,
       SUM(o.total_amount) AS total_spent
FROM Customer c
         JOIN Orders o ON c.id = o.customer_id
GROUP BY c.id, c.name
HAVING SUM(o.total_amount) > (SELECT AVG(spent)
                              FROM (SELECT SUM(total_amount) AS spent
                                    FROM Orders
                                    GROUP BY customer_id) AS avg_subquery);
