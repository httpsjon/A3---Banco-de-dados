# 🎮 Sistema de Locadora de Videogames (Banco de Dados)

Projeto prático desenvolvido para a **Avaliação A3** da disciplina de Banco de Dados. O sistema gerencia filiais, clientes, acervo de consoles e transações de locação, modelado até a **3ª Forma Normal (3FN)** e adequado às diretrizes da **LGPD**.

## 🗂️ Estrutura do Repositório
* `database/01_ddl_criacao.sql` — Criação do banco de dados, tabelas, chaves primárias/estrangeiras e restrições (`CHECK`, `UNIQUE`).
* `database/02_dml_dados.sql` — Povoamento inicial com dados fictícios (anonimizados).
* `database/03_dql_consultas.sql` — Consultas analíticas (`INNER JOIN`, `LEFT JOIN`, `GROUP BY`, `HAVING`).
* `docs/` — Diagrama Entidade-Relacionamento (DER) e Relatório Técnico em PDF.

## 📐 Modelo Entidade-Relacionamento (DER)
![Diagrama Entidade-Relacionamento](files/der_workbench.png)

## 🚀 Como executar o banco de dados
1. Abra o **DBeaver** ou **MySQL Workbench** conectado a um servidor MySQL/MariaDB.
2. Execute os scripts na ordem numérica (`01` -> `02` -> `03`).

## 👥 Integrantes do Grupo
* Iasmyn Ketley Santiagos Rodrigues
* Jonatas Carlos de Sousa
* Renata Ohanna Serafim Santos
