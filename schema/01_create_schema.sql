-- CRIAÇÃO DO BANCO, TABELAS E MASSA DE TESTE

CREATE DATABASE IF NOT EXISTS qa_sql_lab; -- Criação de um novo banco que não existe no SQL
USE qa_sql_lab;


-- Apaga as tabelas caso já existam. A ordem importa para respitas dependências caso tenha futuramente.
DROP TABLE IF EXISTS payments; 
DROP TABLE IF EXISTS customers;

-- Cria a tabela CUSTOMERS(CLIENTE) com o id, nome, email e o status dele no pagamento
CREATE TABLE customers (
	customer_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(120) NOT NULL,
    status VARCHAR(20) NOT NULL
);

-- Cria a tabela PAYMENTS(pagamento) com id, cliente, data do pagamento, valor do pagamento e código de transação
CREATE TABLE payments (
	payment_id INT PRIMARY KEY,
    customer_id INT NOT NULL, -- Sem foreign key de proposito para conseguir simular registro órfão
    payment_date DATETIME NOT NULL,
    amount DECIMAL(10, 2) NOT NULL,
    tx_code VARCHAR(40) NOT NULL
);

