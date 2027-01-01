-- Insere 2 clientes com status de inativo e ativo.
INSERT INTO customers (customer_id, full_name, email, status) VALUES
(1, 'Ana Silva', 'ana.silva@gmail.com', 'ACTIVE'),
(2, 'Amanda Maia', 'amanda.maia@gmail.com', 'ACTIVE'),
(3, 'Bruno Souza', 'bruno.souza123@gmail.com', 'INACTIVE');

-- Insere os pagamentos, sendo que 106 está duplicado no TX e o 107 aponta para cliente 99 inexistente.
INSERT INTO payments (payment_id, customer_id, payment_date, amount, tx_code) VALUES
(101, 1, '2026-11-10 10:00:00', 120.00, 'TX-001'),
(102, 1, '2026-11-25 18:34:10', 80.00, 'TX-002'),
(103, 1, '2026-12-01 09:10:00', 200.00, 'TX-003'),
(104, 2, '2026-10-20 12:00:00', 300.00, 'TX-004'),
(105, 2, '2027-01-01 09:00:00', 150.00, 'TX-005'),
(106, 2, '2027-01-01 09:00:00', 150.00, 'TX-005'), -- duplicidade proposital
(107, 99, '2026-12-31 23:55:10', 90.00, 'TX-006'); -- cliente inexistente 

