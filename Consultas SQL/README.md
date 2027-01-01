# Exercícios de SQL

Atividades da faculdade, feitas com PostgreSQL. Os dados são fictícios.

## Conteúdo

| Pasta | O que pratica | Esquema |
|---|---|---|
| `01-consultas-basicas` | filtros e ordenação | `rh` |
| `02-joins-rh` | `JOIN` e auto-relacionamento | `rh` |
| `03-locadora` | `JOIN`, `GROUP BY`, `HAVING`, agregação, subconsultas, `NOT EXISTS`, CTE | `locadora` |
| `04-alteracao-de-dados` | `INSERT` e `DELETE` | `rh` |

## Como rodar (nesta ordem)

1. Crie um banco no PostgreSQL.
2. `01-consultas-basicas/dados.sql` (cria o esquema `rh`) e depois as respostas de `01` e `02`.
3. `03-locadora/estrutura.sql`, `dados.sql` e `respostas.sql`.
4. `04-alteracao-de-dados/respostas.sql` por último, pois altera o esquema `rh`. Para rodar de novo, execute antes o `dados.sql` do passo 2.

Os arquivos `estrutura.sql` e `01-consultas-basicas/dados.sql` apagam e recriam seus esquemas.
