-- CONFERÊNCIA DE VOLUMETRIA E SOMA POR CLIENTE/MÊS

USE qa_sql_lab;

-- CONFERIR CARGA
SELECT COUNT(*) AS total_customers FROM customers; -- Confirma se entrou 3 clientes antes de confiar no relatório
SELECT COUNT(*) AS total_payments FROM payments; -- Confirma se entrou 7 pagamentos antes de confiar no relatório

-- CONSULTA DE AGREGAÇÃO POR CLIENTE E MÊS
SELECT
	c.customer_id,
    c.full_name,
    DATE_FORMAT(p.payment_date, '%Y-%m') AS payment_month, -- Formata data para ano-mês.
    COUNT(p.payment_id) AS payments_count,
    SUM(p.amount) AS total_amount
FROM payments p
INNER JOIN customers c ON c.customer_id = p.customer_id
WHERE p.payment_date >= '2026-10-01'
and p.payment_date <= '2026-12-20'
GROUP BY c.customer_id, c.full_name, payment_month
ORDER BY payment_month, total_amount DESC;
