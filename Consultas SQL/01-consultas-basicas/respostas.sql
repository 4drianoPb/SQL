SET search_path TO rh;

-- 1. Nome e salário de quem ganha mais de 2850
SELECT nome, salario
FROM func
WHERE salario > 2850
ORDER BY salario DESC;

-- 2. Nome e departamento do funcionário 7566
SELECT nome, cod_dept
FROM func
WHERE cod_func = 7566;

-- 3. Nome e salário fora da faixa de 1500 a 2850
SELECT nome, salario
FROM func
WHERE salario NOT BETWEEN 1500 AND 2850
ORDER BY salario DESC;

-- 4. Contratados entre 20/02/1981 e 01/05/1981, por data de admissão
SELECT nome, cargo, admissao
FROM func
WHERE admissao BETWEEN TO_DATE('20/02/1981', 'DD/MM/YYYY')
                   AND TO_DATE('01/05/1981', 'DD/MM/YYYY')
ORDER BY admissao;

-- 5. Funcionários dos departamentos 10 ou 30, por nome
SELECT nome, cod_dept
FROM func
WHERE cod_dept = 10 OR cod_dept = 30
ORDER BY nome;

-- 6. Ganham mais de 1500 e estão no departamento 10 ou 30
SELECT nome, salario
FROM func
WHERE salario > 1500 AND (cod_dept = 10 OR cod_dept = 30);

-- 7. Nome e cargo de quem não tem gerente
SELECT nome, cargo
FROM func
WHERE cod_ger IS NULL;

-- 8. Quem tem comissão preenchida, do maior salário para o menor
SELECT nome, salario, comissao
FROM func
WHERE comissao IS NOT NULL
ORDER BY salario DESC;

-- 9. Nomes que começam com M
SELECT nome
FROM func
WHERE nome LIKE 'M%';

-- 10. Operadores e analistas com salário diferente de 1000, 3000 e 5000
SELECT nome, cargo, salario
FROM func
WHERE (cargo = 'OPERADOR' OR cargo = 'ANALISTA')
  AND salario NOT IN (1000, 3000, 5000);
