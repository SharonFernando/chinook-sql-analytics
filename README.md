# 🎵 Chinook SQL Analytics (PostgreSQL)

Projeto de análise de dados utilizando **PostgreSQL** e a base de dados clássica **Chinook Database**.

O objetivo deste projeto é demonstrar domínio de:

- SQL relacional
- JOINs complexos
- Agregações
- Window Functions
- CTEs
- Análise de vendas
- Modelagem relacional

---

## 📌 Sobre o Dataset

O projeto utiliza a base **Chinook**, um banco de dados que simula uma loja de músicas digitais.

O modelo inclui entidades como:

- Customers
- Employees (Sales Agents)
- Invoices
- Invoice Lines
- Tracks
- Albums
- Artists
- Playlists
- Genres
- Media Types

A base foi carregada em um ambiente PostgreSQL local.

---

## 🛠️ Tecnologias Utilizadas

- PostgreSQL
- SQL (ANSI + PostgreSQL Functions)
- Git & GitHub

---

## 📊 Etapas da Análise

O projeto está dividido em blocos progressivos:

### 🔹 1. Consultas Básicas
- Filtros com WHERE
- CONCAT
- DISTINCT
- Seleções condicionais

### 🔹 2. JOINs Relacionais
- Relacionamento entre Customers, Invoices e Employees
- Associação de Tracks com Artists e Albums

### 🔹 3. Agregações
- Total de vendas por Sales Agent
- Total de invoices por país
- Número de itens por invoice
- Total de tracks por playlist

### 🔹 4. Análises Avançadas
- Ranking de Sales Agents por ano
- Ranking geral de vendas
- Total de vendas por país
- Top 5 tracks mais vendidas
- Top 3 artistas com maior volume de vendas
- Media Type mais consumido
- Análise de invoices com múltiplos gêneros

---

## 📈 Exemplos de Análises Realizadas

### 🏆 Ranking de Sales Agents por Receita

Utilização de `RANK()` com `PARTITION BY` para classificação anual de performance.

### 🌎 País com Maior Receita

Agregação de vendas por `billing_country` para identificar mercados mais relevantes.

### 🎶 Artistas Mais Vendidos

Cruzamento entre:
- InvoiceLine
- Track
- Album
- Artist

Para identificar os artistas com maior volume de vendas.

---

## 🧠 Conceitos Demonstrados

- Granularidade correta (nível invoice vs invoice_line)
- Uso consciente de `LEFT JOIN`
- Evitar multiplicação de linhas
- Funções de data (`EXTRACT`)
- Window Functions
- CTEs (`WITH`)
- Boas práticas de organização SQL

---

## 🚀 Como Executar

1. Criar banco PostgreSQL
2. Executar o script de criação do schema
3. Executar o arquivo `chinook.sql`

---

## 🎯 Objetivo do Projeto

Este projeto foi desenvolvido como parte do meu portfólio em Análise de Dados, com foco em:

- SQL intermediário/avançado
- Análise de dados estruturados
- Modelagem relacional
- Pensamento analítico aplicado a dados de vendas

---

## 👨‍💻 Autor

**Sharon Fernando**

Projeto desenvolvido para portfólio em Análise de Dados.
