-- BUSCA DE REGISTROS ÓRFÃOS

USE qa_sql_lab;
SELECT
	p.payment_id,
    p.customer_id,
    p.tx_code,
    p.amount,
    p.payment_date
FROM payments p
LEFT JOIN customers c -- Soma tudo que as duas tabelas tem em comum + os NULL (O que não for comum)
	ON c.customer_id = p.customer_id
WHERE c.customer_id IS NULL; -- Pega apenas o resultado NULL, ou seja, que existe no payments e não existe no customers

