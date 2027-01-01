-- BUSCA DE DUPLICIDADES

USE qa_sql_lab;
SELECT
	tx_code,
    COUNT(*) AS occurrences,
    SUM(amount) AS total_dupli_amount,
    GROUP_CONCAT(payment_id ORDER BY payment_id) AS payment_ids -- Entrega quais IDs estão duplicados
FROM payments
GROUP BY tx_code -- agrupa os pagamentos pelo código da transação
HAVING COUNT(*) > 1; -- Filtra os grupos que aparecem mais de uma vez
