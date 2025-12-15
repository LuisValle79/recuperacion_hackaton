-- Datos de prueba para la tabla students
INSERT INTO students (dni, first_name, last_name, promotion, date) VALUES 
('12345678', 'Juan', 'Pérez', '2024-I', '2024-01-15'),
('87654321', 'María', 'García', '2024-I', '2024-01-16'),
('11223344', 'Carlos', 'López', '2024-II', '2024-07-10'),
('44332211', 'Ana', 'Martínez', '2024-II', '2024-07-11'),
('55667788', 'Luis', 'Valle', '2024-I', '2024-01-20')
ON DUPLICATE KEY UPDATE 
dni = VALUES(dni),
first_name = VALUES(first_name),
last_name = VALUES(last_name),
promotion = VALUES(promotion),
date = VALUES(date);