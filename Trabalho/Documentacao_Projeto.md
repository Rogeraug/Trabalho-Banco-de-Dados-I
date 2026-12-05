# Sistema de Locação de Veículos

**Instituição:** Instituto Federal Goiano (IF Goiano) – Campus Ceres  
**Curso:** Sistemas de Informação  
**Disciplina:** Banco de Dados I (2º Período)  
**Integrantes:** [Matheus da Silva Martins], [Pedro Henrique Gonçalves Ribeiro], [Roger Augusto Camargo de Faria], [Weber Júnior Lopes de Azevedo]  
**Professor:** Paulo Henrique Araujo  
**Local e Data:** Ceres – GO, 2026  

---

## 1. Apresentação e Objetivo do Sistema
O **Sistema de Locação de Veículos** é um banco de dados relacional em MySQL 8 criado para organizar os registros de uma pequena locadora de carros, permitindo controlar clientes, veículos, funcionários, contratos de locação e pagamentos de forma prática e segura.

## 2. Descrição do Cenário e Problema Atendido
Em uma locadora pequena, o controle em papel ou planilhas gera problemas como cadastro duplicado de CPF ou placa, dificuldade para saber quais carros estão disponíveis e falta de controle sobre quem atendeu cada locação ou quais pagamentos estão pendentes. O banco de dados resolve esses problemas centralizando as informações e garantindo a integridade entre elas.

## 3. Principais Informações Armazenadas e Operações
- **Informações:** dados dos clientes, frota de veículos, funcionários, contratos de locação e pagamentos.
- **Operações:** cadastro de clientes/veículos/funcionários, registro de locações, registro de pagamentos, atualização de dados, exclusão segura e consultas gerenciais.

## 4. Modelagem (MER e DER)
O banco `locadora_veiculos` possui **5 tabelas relacionadas** (`clientes`, `veiculos`, `funcionarios`, `locacoes`, `pagamentos`). O diagrama completo encontra-se no arquivo `DER.mmd`.

### Relacionamentos e Cardinalidades
- `clientes` (1) : (N) `locacoes` — Um cliente pode fazer várias locações.
- `veiculos` (1) : (N) `locacoes` — Um veículo pode ser alugado várias vezes em datas diferentes.
- `funcionarios` (1) : (N) `locacoes` — Um funcionário pode atender várias locações.
- `locacoes` (1) : (N) `pagamentos` — Uma locação pode ter um ou mais pagamentos.

## 5. Estrutura Lógica das 5 Tabelas
1. **`clientes`**: `id_cliente` (PK), `nome`, `cpf` (UNIQUE), `cnh` (UNIQUE), `telefone`, `email`, `endereco`, `data_cadastro`.
2. **`veiculos`**: `id_veiculo` (PK), `placa` (UNIQUE), `marca`, `modelo`, `ano`, `categoria`, `valor_diaria`, `status`.
3. **`funcionarios`**: `id_funcionario` (PK), `nome`, `cpf` (UNIQUE), `cargo`, `telefone`, `data_admissao`.
4. **`locacoes`**: `id_locacao` (PK), `id_cliente` (FK), `id_veiculo` (FK), `id_funcionario` (FK), `data_retirada`, `data_prevista_devolucao`, `data_devolucao`, `valor_total`, `status_locacao`.
5. **`pagamentos`**: `id_pagamento` (PK), `id_locacao` (FK), `data_pagamento`, `valor_pago`, `forma_pagamento`, `status_pagamento`.

## 6. Scripts SQL
- **`01_criacao_e_populacao.sql`**: cria o banco `locadora_veiculos`, as 5 tabelas com suas chaves e restrições, e insere 52 registros consistentes.
- **`02_manipulacao_e_consultas.sql`**: executa 3 `UPDATE`, 2 `DELETE` seguros (sem erro de chave estrangeira) e 12 consultas cobrindo `SELECT`, `WHERE`, `ORDER BY`, `DISTINCT`, `LIMIT`, `AND`, `OR`, `BETWEEN`, `LIKE`, `COUNT()`, `SUM()`, `AVG()`, `MAX()`, `MIN()`, `GROUP BY`, `INNER JOIN` e `LEFT JOIN`.

## 7. Evidências de Execução (MySQL Workbench)
- **Print 1 – Criação do Banco e Tabelas:** `[Colar captura de tela aqui]`
- **Print 2 – Inserção dos Dados (`INSERT INTO`):** `[Colar captura de tela aqui]`
- **Print 3 – Atualização e Exclusão (`UPDATE` e `DELETE`):** `[Colar captura de tela aqui]`
- **Print 4 – Resultados das 12 Consultas:** `[Colar captura de tela aqui]`
