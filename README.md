# QA SQL Data Validation (MySQL)

[🇺🇸 English](#english) | [🇧🇷 Português](#português)

---

## English

SQL data validation and quality assurance portfolio using **MySQL** to verify data integrity, business rules, period-based aggregations, duplicates, and orphan records.

> **Note:** All queries run against public sample schemas (such as **Sakila** or synthetic lab databases) so no confidential or production data is exposed.

### Project Structure

```text
.
├── schema/           # Database schema scripts or sample references
├── seed/             # Sample data inserts and load verification checks
├── queries/          # Organized SQL validation queries by QA goal
├── docs/             # Validation notes and QA rationale
└── README.md
```

### Planned Scope

- **Business Aggregations:** Revenue/activity totals grouped by customer and month
- **Data Integrity:** Orphan records and missing foreign key references
- **Data Quality:** Duplicate detection and critical `NULL` value checks
- **Edge Cases:** Date boundary validations (`>=` / `<` vs `BETWEEN`), zero, or negative amounts

### How to Use

1. Open your **MySQL** client (MySQL Workbench, Command Line Client, or DBeaver).
2. Load the sample schema (`schema/`) and seed data (`seed/`), or connect to your local **Sakila** database.
3. Run the scripts in `queries/` individually and inspect the results.

### Status

🚧 *Work in progress — setting up repository structure and local MySQL environment.*

---

## Português

Portfólio de validação de dados e garantia da qualidade (QA) utilizando **MySQL** para verificar integridade referencial, regras de negócio, agregações por período, duplicidades e registros órfãos.

> **Observação:** Todas as consultas são executadas em bases públicas de exemplo (como **Sakila** ou bancos de laboratório fictícios), sem exposição de dados confidenciais ou de produção.

### Estrutura do Projeto

```text
.
├── schema/           # Scripts de criação de schema ou referências
├── seed/             # Massa de dados de exemplo e checks de carga
├── queries/          # Consultas SQL organizadas por objetivo de QA
├── docs/             # Anotações de validação e justificativa de QA
└── README.md
```

### Escopo Planejado

- **Agregações de Negócio:** Totais de movimentação/pagamento agrupados por cliente e mês
- **Integridade de Dados:** Registros órfãos e referências de chave estrangeira inválidas
- **Qualidade de Dados:** Detecção de duplicidades e verificação de campos críticos `NULL`
- **Casos de Borda:** Validação de limites de data (`>=` / `<` vs `BETWEEN`), valores zerados ou negativos

### Como Usar

1. Abra seu cliente **MySQL** (MySQL Workbench, Command Line Client ou DBeaver).
2. Carregue o schema de exemplo (`schema/`) e os dados (`seed/`), ou conecte-se ao seu banco **Sakila** local.
3. Execute os scripts da pasta `queries/` individualmente e analise os retornos.

### Status

🚧 *Em andamento — configurando a estrutura do repositório e o ambiente local MySQL.*
