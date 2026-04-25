CREATE DATABASE Promotion_Method;
USE Promotion_Method;


CREATE TABLE Students (
    id INT PRIMARY KEY,
    email VARCHAR(255),
    created_at DATE
);

CREATE TABLE Payments (
    id INT PRIMARY KEY,
    student_id INT,
    amount DECIMAL(10,2),
    payment_date DATE
);


INSERT INTO Students (id, email, created_at) VALUES
(1, 'an.nguyen@gmail.com', '2023-01-10'),
(2, 'binh.tran@gmail.com', '2023-03-15'),
(3, 'chi.le@gmail.com', '2023-05-20'),
(4, 'dung.pham@gmail.com', '2023-07-25'),
(5, 'hoa.vo@gmail.com', '2023-09-30'),
(6, 'khanh.do@gmail.com', '2024-01-05'),
(7, 'linh.hoang@gmail.com', '2024-02-14'),
(8, 'minh.ngo@gmail.com', '2024-03-01'),
(9, 'ngoc.bui@gmail.com', '2024-03-10'),
(10, 'phuc.dang@gmail.com', '2024-04-01');


INSERT INTO Payments (id, student_id, amount, payment_date) VALUES
(1, 1, 100.00, '2024-01-15'),
(2, 2, 150.00, '2024-02-20'),
(3, 3, 200.00, '2024-03-10'),

(4, 4, 120.00, '2023-12-25'),
(5, 5, 130.00, '2023-11-11'),


(6, 6, 180.00, '2025-01-01'),

(7, NULL, 999.00, '2024-05-01'),

(8, 1, 50.00, '2024-06-01');

SELECT s.id AS 'Số thứ tự', s.email AS 'Email'
FROM Students s
WHERE NOT EXISTS (
	SELECT 1
    FROM Payments p
    WHERE p.id = s.id
    AND payment_date < '2025-01-01'
    AND payment_date >= '2024-01-01'
);


