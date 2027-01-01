# Test Cases Documentation | Documentação de Casos de Teste

[🇺🇸 English](#english) | [🇧🇷 Português](#português)

---

## English

### Database Under Test
- **Name:** `qa_sql_lab` (Local QA Lab Database)
- **Engine:** MySQL Server 8.0 (`127.0.0.1:3306`)
- **Authentication:** `root` (local environment)

> **Important Note:** The `qa_sql_lab` database intentionally omits a `FOREIGN KEY` constraint on `payments.customer_id` and a `UNIQUE` constraint on `payments.tx_code`. This allows simulating real-world data integrity defects (orphan records and duplicates) for QA validation queries.

### Test Cases Matrix

| ID | Scenario | Type | Script | Expected Result | Validations (SQL) |
|----|----------|------|--------|-----------------|-------------------|
| SQL-01 | Verify loaded record counts (smoke check) | `Smoke Check` | `queries/01_smoke_and_aggregation.sql` | `3` customers, `7` payments | `COUNT(*)` matches seeded rows in `customers` and `payments` |
| SQL-02 | Aggregate total payments by customer and month (Q1 2026) | `Aggregation` | `queries/01_smoke_and_aggregation.sql` | Grouped totals per month (`2026-01` to `2026-03`) | `INNER JOIN` + `SUM(amount)` + `GROUP BY`; orphan payment `107` is excluded |
| SQL-03 | Detect orphan payment records (Negative / Integrity) | `Integrity` | `queries/02_validate_orphans.sql` | `1` defect found (`payment_id = 107`) | `LEFT JOIN ... WHERE c.customer_id IS NULL` returns `customer_id = 99`, `tx_code = 'TX-006'`, `amount = 90.00` |
| SQL-04 | Detect duplicate transaction codes (Negative / Integrity) | `Integrity` | `queries/03_validate_duplicates.sql` | `1` defect found (`tx_code = 'TX-005'`) | `GROUP BY tx_code HAVING COUNT(*) > 1` returns `occurrences = 2`, `total_duplicated_amount = 300.00`, `payment_ids = '105,106'` |

---

## Português

### Banco de Dados Testado
- **Nome:** `qa_sql_lab` (Banco de Dados Local para Laboratório de QA)
- **Servidor/Motor/Programa:** MySQL Server 8.0 (`127.0.0.1:3306`)
- **Autenticação:** `root` (ambiente local)

> **Observação Importante:** O banco `qa_sql_lab` omite propositalmente a restrição `FOREIGN KEY` em `payments.customer_id` e a restrição `UNIQUE` em `payments.tx_code`. Isso permite simular defeitos reais de integridade de dados (registros órfãos e duplicidades) para as queries de validação de QA.

### Matriz de Casos de Teste

| ID | Cenário | Tipo | Script | Resultado Esperado | Validações (SQL) |
|----|---------|------|--------|--------------------|------------------|
| SQL-01 | Conferir volumetria da carga (smoke check) | `Smoke Check` | `queries/01_smoke_and_aggregation.sql` | `3` clientes, `7` pagamentos | `COUNT(*)` bate com as linhas inseridas em `customers` e `payments` |
| SQL-02 | Agregar total de pagamentos por cliente e mês (1º tri 2026) | `Agregação` | `queries/01_smoke_and_aggregation.sql` | Totais agrupados por mês (`2026-01` a `2026-03`) | `INNER JOIN` + `SUM(amount)` + `GROUP BY`; pagamento órfão `107` é excluído |
| SQL-03 | Detectar pagamentos órfãos (Negativo / Integridade) | `Integridade` | `queries/02_validate_orphans.sql` | `1` defeito encontrado (`payment_id = 107`) | `LEFT JOIN ... WHERE c.customer_id IS NULL` retorna `customer_id = 99`, `tx_code = 'TX-006'`, `amount = 90.00` |
| SQL-04 | Detectar códigos de transação duplicados (Negativo / Integridade) | `Integridade` | `queries/03_validate_duplicates.sql` | `1` defeito encontrado (`tx_code = 'TX-005'`) | `GROUP BY tx_code HAVING COUNT(*) > 1` retorna `occurrences = 2`, `total_duplicated_amount = 300.00`, `payment_ids = '105,106'` |
