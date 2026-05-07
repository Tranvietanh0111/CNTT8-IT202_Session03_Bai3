
CREATE TABLE customers (
    customer_id int primary key auto_increment,
    full_name varchar(100),
    email varchar(100),
    city varchar(50),
    last_purchase_date date,
    status varchar(20),
    gender varchar(10),
    date_of_birth date,
    points int,
    address varchar(255)
) ENGINE=innodb DEFAULT CHARSET=utf8mb4;


INSERT INTO customers (full_name, email, city, last_purchase_date, status) 
VALUES
('Nguyễn Văn A', 'anv@gmail.com', 'Hà Nội', '2025-05-20', 'Active'), 
('Trần Thị B', 'btt@gmail.com', 'Hà Nội', '2026-02-10', 'Active'), 
('Lê Văn C', NULL, 'Hà Nội', '2025-01-15', 'Active'),          
('Phạm Minh D', 'dpm@gmail.com', 'Hà Nội', '2024-12-01', 'Locked'),
('Hoàng An E', 'eha@gmail.com', 'TP HCM', '2025-03-01', 'Active');  

SELECT c.full_name, c.email
FROM customers as c
WHERE city = 'Hà Nội'
  AND last_purchase_date <= '2025-10-01'
  AND status != 'Locked'
  AND email is NOT NULL
  AND email != '';