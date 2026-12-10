-- ============================================================================
-- Trabalho - Banco de Dados I (2º Período)
-- IF Goiano - Campus Ceres | Sistemas de Informação
-- Prof.: Paulo Henrique
-- Manipulação de Dados (UPDATE / DELETE) e 12 Consultas SQL
-- ============================================================================

USE locadora_veiculos;

-- ============================================================================
-- Manipulação de Dados (UPDATE / DELETE)
-- ============================================================================


-- TABELA PAGAMENTOS

-- Atualiza o status de pagamento do pagamento 7 #1
UPDATE pagamentos SET status_pagamento = 'Pago' WHERE id_pagamento = 7;

-- Deleta o pagamento 3 #2
DELETE FROM pagamentos WHERE id_pagamento = 3;

-- Atualiza status de pagamento do pagamento 1 #3
UPDATE pagamentos SET status_pagamento = 'Cancelado' WHERE id_pagamento = 1;

-- Atualiza o método de pagamento realizado do pagamento 1 #4
UPDATE pagamentos SET forma_pagamento = 'Cartão de Crédito' WHERE id_pagamento = 1;

-- Deleta o pagamento 1 #5
DELETE FROM pagamentos WHERE id_pagamento = 1;

-- Atualiza a data de pagamento do pagamento 3 #6
UPDATE pagamentos SET data_pagamento = '2026-02-06' WHERE id_pagamento = 3;

-- Deleta o pagamento 5 #7
DELETE FROM pagamentos WHERE id_pagamento = 5;

-- Atualiza a forma de pagamento do pagamento 4 #8
UPDATE pagamentos SET forma_pagamento = 'Cartão de Débito' WHERE id_pagamento = 4;

-- Atualiza o status de pagamento do pagamento 8 #9
UPDATE pagamentos SET status_pagamento = 'Pago' WHERE id_pagamento = 8;

-- Deleta o pagamento 4 #10
DELETE FROM pagamentos WHERE id_pagamento = 4;


-- TABELA LOCAÇÕES


-- Atualiza a locação 7 para finalizada e define a data de devolução #1
UPDATE locacoes SET status_locacao = 'Finalizada', data_devolucao = '2026-04-04' WHERE id_locacao = 7;

-- Deleta a locação 4 #2
DELETE FROM locacoes WHERE id_locacao = 4;

-- Deleta a locação 1 #3
DELETE FROM locacoes WHERE id_locacao = 1;

-- Atualiza a locação 8 para cancelada e define a data de devolução #4
UPDATE locacoes SET status_locacao = 'Cancelada', data_devolucao = '2026-04-08' WHERE id_locacao = 8;

-- Deleta a locação 5 #5
DELETE FROM locacoes WHERE id_locacao = 5;

-- Deleta a locação 3 #6
DELETE FROM locacoes WHERE id_locacao = 3;

-- Atualiza a locação 9 para finalizada e define a data de devolução #7
UPDATE locacoes SET status_locacao = 'Finalizada', data_devolucao = '2026-04-12' WHERE id_locacao = 9;

-- Atualiza o status da locação 2 para cancelada #8
UPDATE locacoes SET status_locacao = 'Cancelada' WHERE id_locacao = 2;

-- Atualiaza o valor total da locação 6 #9
UPDATE locacoes SET valor_total = 450.00 WHERE id_locacao = 6;

-- Atualiza a locação 10 para cancelada #10
UPDATE locacoes SET status_locacao = 'Cancelada' WHERE id_locacao = 10;



-- TABELA VEICULOS

-- Atualiza o status do veículo 10 #1
UPDATE veiculos SET status = 'Disponível' WHERE id_veiculo = 10;

-- Atualiza o valor da diária do veículo 6 #2
UPDATE veiculos SET valor_diaria = 265.00 WHERE id_veiculo = 6;

-- Atualiza o ano do veículo 5 #3 
UPDATE veiculos SET ano = 2023 WHERE id_veiculo = 5;

-- Deleta o veículo 4 #4
DELETE FROM veiculos WHERE id_veiculo = 4;

-- Atualiza o status do veículo 3 #5
UPDATE veiculos SET status = 'Manutenção' WHERE id_veiculo = 3;

-- Atualiza a placa do veículo 2 #6
UPDATE veiculos SET placa = 'XYZ9876' WHERE id_veiculo = 2;

-- Atualiza a categoria do veículo 1 #7
UPDATE veiculos SET categoria = 'SUV' WHERE id_veiculo = 1;

-- Atualiza o valor da diária do veículo 9 #8
UPDATE veiculos SET valor_diaria = 180.00 WHERE id_veiculo = 9;

-- Atualiza o status do veículo 9 #9
UPDATE veiculos SET status = 'Alugado' WHERE id_veiculo = 9;

-- Atualiza o status do veículo 10 #10
UPDATE veiculos SET status = 'Disponível' WHERE id_veiculo = 10;


-- TABELA CLIENTES

-- Atualiza o telefone do cliente 1 #1
UPDATE clientes SET telefone = '(62) 99888-7766' WHERE id_cliente = 1;

-- Atualiza o email do cliente 1 #2
UPDATE clientes SET email = 'matheus@gmail.com' WHERE id_cliente = 1;

-- Deleta o cliente 1 #3
DELETE  FROM clientes WHERE id_cliente = 1;

-- Atualiza o endereço do cliente 3 #4
UPDATE clientes SET endereco = 'Rua A, 67, Carmo-GO' WHERE id_cliente = 3;

-- Atualiza o telefone do cliente 3 #5
UPDATE clientes SET telefone = '(62) 99777-4411' WHERE id_cliente = 3;

-- Atualiza o endereço do cliente 6 #6 
UPDATE clientes SET endereco = 'Rua B, 68, Carmo-GO' WHERE id_cliente = 6;

-- Atualiza o email do cliente 5 #7
UPDATE clientes SET email = 'roger@gmail.com' WHERE id_cliente = 5;

-- Deleta o cliente 3 #8
DELETE  FROM clientes WHERE id_cliente = 3;

-- Atualiza o telefone do cliente 5 #9
UPDATE clientes SET telefone = '(62) 99333-5566' WHERE id_cliente = 5;

-- Deleta o cliente 10 #10
DELETE  FROM clientes WHERE id_cliente = 10;


-- TABELA FUNCIONÁRIOS

-- Atualiza o cargo do funcionário 1 #1
UPDATE funcionarios SET cargo = 'Gerente' WHERE id_funcionario = 1;

-- Deleta o funcionário 10 #2
DELETE FROM funcionarios WHERE id_funcionario = 10;

-- Atualiza o telefone do funcionário 7 #3
UPDATE funcionarios SET telefone = '(62) 99444-5577' WHERE id_funcionario = 7;

-- Atualiza o nome do funcionário 3 #4
UPDATE funcionarios SET nome = 'Carlos Eduardo' WHERE id_funcionario = 3;

-- Atualiza o nome do funcionário 2 #5
UPDATE funcionarios SET nome = 'Maria Silva' WHERE id_funcionario = 2;

-- Atualiza o cargo do funcionário 4 #6
UPDATE funcionarios SET cargo = 'Atendente' WHERE id_funcionario = 4;

-- Deleta o telefone do funcionário 3 #7
UPDATE funcionarios SET telefone = '(62) 99666-7788' WHERE id_funcionario = 3;

-- Atualiza o nome do funcionário 9 #8
UPDATE funcionarios SET nome = 'Fernanda Silva' WHERE id_funcionario = 9;

-- Atualiza o telefone do funcionário 9 #9
UPDATE funcionarios SET telefone = '(62) 99555-6677' WHERE id_funcionario = 9;

-- Deleta o funcionário 9 #10
DELETE FROM funcionarios WHERE id_funcionario = 9;


-- ============================================================================
--  12 CONSULTAS SQL
-- ============================================================================

-- 01. Quais veículos estão disponíveis com diária até R$ 200,00?
SELECT * FROM veiculos WHERE status = 'Disponível' AND valor_diaria <= 200.00 ORDER BY valor_diaria ASC;

-- 02. Quais veículos estão indisponíveis no momento (Alugado ou Manutenção)?
SELECT * FROM veiculos WHERE status = 'Alugado' OR status = 'Manutenção' ORDER BY modelo ASC;

-- 03. Quais locações foram iniciadas entre 01/01/2026 e 31/03/2026?
SELECT * FROM locacoes WHERE data_retirada BETWEEN '2026-01-01' AND '2026-03-31';

-- 04. Quais clientes moram em Ceres-GO e têm a letra 'a' no nome?
SELECT * FROM clientes WHERE endereco LIKE '%Ceres-GO%' AND nome LIKE '%a%' ORDER BY nome ASC;

-- 05. Qual o cliente, veículo e funcionário de cada locação finalizada?
SELECT l.id_locacao,
       c.nome AS cliente,
       v.modelo AS veiculo,
       f.nome AS funcionario,
       l.data_retirada,
       l.data_devolucao,
       l.valor_total
FROM locacoes l
INNER JOIN clientes c ON l.id_cliente = c.id_cliente
INNER JOIN veiculos v ON l.id_veiculo = v.id_veiculo
INNER JOIN funcionarios f ON l.id_funcionario = f.id_funcionario
WHERE l.status_locacao = 'Finalizada'
ORDER BY l.data_retirada DESC;


-- 06. Quantos veículos existem por categoria e qual a média, menor e maior diária?
SELECT categoria,
       COUNT(id_veiculo) AS total_veiculos,
       AVG(valor_diaria) AS media_diaria,
       MIN(valor_diaria) AS menor_diaria,
       MAX(valor_diaria) AS maior_diaria
FROM veiculos
GROUP BY categoria
ORDER BY media_diaria DESC;


-- 07. Qual o valor total já recebido em pagamentos confirmados ('Pago')?
SELECT SUM(p.valor_pago) AS faturamento_confirmado
FROM pagamentos p
INNER JOIN locacoes l ON p.id_locacao = l.id_locacao
WHERE p.status_pagamento = 'Pago';


-- 08. Quais são os 3 funcionários que mais realizaram atendimentos de locação?
SELECT f.nome AS funcionario,
       f.cargo,
       COUNT(l.id_locacao) AS total_atendimentos
FROM funcionarios f
INNER JOIN locacoes l ON f.id_funcionario = l.id_funcionario
GROUP BY f.id_funcionario, f.nome, f.cargo
ORDER BY total_atendimentos DESC
LIMIT 3;


-- 09. Qual o total recebido por cada forma de pagamento confirmada?
SELECT p.forma_pagamento,
       SUM(p.valor_pago) AS total_recebido
FROM pagamentos p
INNER JOIN locacoes l ON p.id_locacao = l.id_locacao
WHERE p.status_pagamento = 'Pago'
GROUP BY p.forma_pagamento
ORDER BY total_recebido DESC;

-- 10. Quantas locações cada cliente realizou (incluindo quem nunca alugou)?
SELECT c.id_cliente,
       c.nome,
       COUNT(l.id_locacao) AS quantidade_locacoes
FROM clientes c
LEFT JOIN locacoes l ON c.id_cliente = l.id_cliente
GROUP BY c.id_cliente, c.nome
ORDER BY quantidade_locacoes DESC, c.nome ASC;

-- 11. Quantas vezes cada veículo da frota foi alugado (incluindo os nunca alugados)?
SELECT v.id_veiculo,
       v.modelo,
       v.placa,
       COUNT(l.id_locacao) AS vezes_alugado
FROM veiculos v
LEFT JOIN locacoes l ON v.id_veiculo = l.id_veiculo
GROUP BY v.id_veiculo, v.modelo, v.placa;

-- 12. Quais são as categorias distintas de veículos cadastradas na frota?
SELECT DISTINCT categoria FROM veiculos ORDER BY categoria ASC;
