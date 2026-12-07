-- ============================================================================
-- Trabalho Prático - Banco de Dados I (2º Período)
-- IF Goiano - Campus Ceres | Sistemas de Informação
-- Prof.: Paulo Henrique Araujo
-- Tema: Sistema de Locação de Veículos
-- ============================================================================

DROP DATABASE IF EXISTS locadora_veiculos;
CREATE DATABASE locadora_veiculos;
USE locadora_veiculos;

-- 1. Tabela de clientes
CREATE TABLE clientes (
    id_cliente INT NOT NULL AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    cpf VARCHAR(14) NOT NULL UNIQUE,
    cnh VARCHAR(20) NOT NULL UNIQUE,
    telefone VARCHAR(20) NOT NULL,
    email VARCHAR(100) NOT NULL,
    endereco VARCHAR(150) NOT NULL,
    data_cadastro DATE NOT NULL,
    PRIMARY KEY (id_cliente)
);

-- 2. Tabela de veículos
CREATE TABLE veiculos (
    id_veiculo INT NOT NULL AUTO_INCREMENT,
    placa VARCHAR(10) NOT NULL UNIQUE,
    marca VARCHAR(50) NOT NULL,
    modelo VARCHAR(50) NOT NULL,
    ano INT NOT NULL,
    categoria VARCHAR(30) NOT NULL,
    valor_diaria DECIMAL(10,2) NOT NULL,
    status VARCHAR(20) NOT NULL,
    PRIMARY KEY (id_veiculo)
);

-- 3. Tabela de funcionários
CREATE TABLE funcionarios (
    id_funcionario INT NOT NULL AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    cpf VARCHAR(14) NOT NULL UNIQUE,
    cargo VARCHAR(50) NOT NULL,
    telefone VARCHAR(20) NOT NULL,
    data_admissao DATE NOT NULL,
    PRIMARY KEY (id_funcionario)
);

-- 4. Tabela de locações (depende de clientes, veiculos e funcionarios)
CREATE TABLE locacoes (
    id_locacao INT NOT NULL AUTO_INCREMENT,
    id_cliente INT NOT NULL,
    id_veiculo INT NOT NULL,
    id_funcionario INT NOT NULL,
    data_retirada DATE NOT NULL,
    data_prevista_devolucao DATE NOT NULL,
    data_devolucao DATE NULL,
    valor_total DECIMAL(10,2) NOT NULL,
    status_locacao VARCHAR(20) NOT NULL,
    PRIMARY KEY (id_locacao),
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente),
    FOREIGN KEY (id_veiculo) REFERENCES veiculos(id_veiculo),
    FOREIGN KEY (id_funcionario) REFERENCES funcionarios(id_funcionario)
);

-- 5. Tabela de pagamentos (depende de locacoes)
CREATE TABLE pagamentos (
    id_pagamento INT NOT NULL AUTO_INCREMENT,
    id_locacao INT NOT NULL,
    data_pagamento DATE NOT NULL,
    valor_pago DECIMAL(10,2) NOT NULL,
    forma_pagamento VARCHAR(30) NOT NULL,
    status_pagamento VARCHAR(20) NOT NULL,
    PRIMARY KEY (id_pagamento),
    FOREIGN KEY (id_locacao) REFERENCES locacoes(id_locacao)
);

-- ============================================================================
-- INSERÇÃO DE DADOS (mínimo de 10 registros por tabela)
-- ============================================================================

INSERT INTO clientes (nome, cpf, cnh, telefone, email, endereco, data_cadastro) VALUES
('Ana Paula Ferreira', '111.222.333-44', '10000000101', '(62) 99111-1001', 'ana.ferreira@gmail.com', 'Rua das Flores, 120, Ceres-GO', '2025-11-10'),
('Bruno Henrique Silva', '222.333.444-55', '10000000102', '(62) 99111-1002', 'bruno.silva@gmail.com', 'Av. Bernardo Sayão, 450, Ceres-GO', '2025-11-15'),
('Camila Costa Oliveira', '333.444.555-66', '10000000103', '(62) 99111-1003', 'camila.oliveira@gmail.com', 'Rua 14, 88, Rialma-GO', '2025-12-01'),
('Daniel Souza Martins', '444.555.666-77', '10000000104', '(62) 99111-1004', 'daniel.martins@gmail.com', 'Av. Brasil, 900, Ceres-GO', '2025-12-10'),
('Eduarda Lima Santos', '555.666.777-88', '10000000105', '(62) 99111-1005', 'eduarda.santos@gmail.com', 'Rua Goiás, 310, Rubiataba-GO', '2025-12-20'),
('Felipe Almeida Rocha', '666.777.888-99', '10000000106', '(62) 99111-1006', 'felipe.rocha@gmail.com', 'Av. Goiás, 512, Ceres-GO', '2026-01-05'),
('Gabriela Mendes Dias', '777.888.999-00', '10000000107', '(62) 99111-1007', 'gabriela.dias@gmail.com', 'Rua São Paulo, 75, Rialma-GO', '2026-01-12'),
('Hugo Pereira Nogueira', '888.999.000-11', '10000000108', '(62) 99111-1008', 'hugo.nogueira@gmail.com', 'Rua 08, 220, Ceres-GO', '2026-01-20'),
('Isabela Ribeiro Castro', '999.000.111-22', '10000000109', '(62) 99111-1009', 'isabela.castro@gmail.com', 'Av. Central, 610, Carmo do Rio Verde-GO', '2026-02-01'),
('João Pedro Barbosa', '000.111.222-33', '10000000110', '(62) 99111-1010', 'joao.barbosa@gmail.com', 'Rua das Palmeiras, 45, Ceres-GO', '2026-02-15'),
('Cliente Cadastro Engano', '123.456.789-00', '10000000111', '(62) 99111-9999', 'teste.engano@gmail.com', 'Rua Temporária, 01, Ceres-GO', '2026-04-12');

INSERT INTO veiculos (placa, marca, modelo, ano, categoria, valor_diaria, status) VALUES
('ABC1D23', 'Fiat', 'Argo', 2023, 'Econômico', 120.00, 'Disponível'),
('DEF2E34', 'Chevrolet', 'Onix', 2024, 'Econômico', 130.00, 'Disponível'),
('GHI3F45', 'Hyundai', 'HB20S', 2023, 'Sedan', 180.00, 'Disponível'),
('JKL4G56', 'Jeep', 'Renegade', 2024, 'SUV', 220.00, 'Disponível'),
('MNO5H67', 'Volkswagen', 'Polo', 2023, 'Econômico', 150.00, 'Disponível'),
('PQR6I78', 'Toyota', 'Corolla', 2024, 'Sedan', 250.00, 'Disponível'),
('STU7J89', 'Fiat', 'Mobi', 2022, 'Econômico', 140.00, 'Alugado'),
('VWX8K90', 'Volkswagen', 'T-Cross', 2024, 'SUV', 190.00, 'Alugado'),
('YZA9L01', 'Toyota', 'Hilux', 2024, 'Picape', 280.00, 'Disponível'),
('BCD0M12', 'Renault', 'Kwid', 2022, 'Econômico', 110.00, 'Manutenção');

INSERT INTO funcionarios (nome, cpf, cargo, telefone, data_admissao) VALUES
('Lucas Andrade', '101.202.303-01', 'Atendente', '(62) 98200-0001', '2023-03-01'),
('Mariana Lopes', '101.202.303-02', 'Atendente', '(62) 98200-0002', '2023-05-15'),
('Rafael Teixeira', '101.202.303-03', 'Consultor de Locação', '(62) 98200-0003', '2024-01-10'),
('Juliana Moraes', '101.202.303-04', 'Gerente', '(62) 98200-0004', '2022-08-20'),
('Thiago Azevedo', '101.202.303-05', 'Atendente', '(62) 98200-0005', '2024-06-01'),
('Patrícia Gomes', '101.202.303-06', 'Consultor de Locação', '(62) 98200-0006', '2024-09-12'),
('Rodrigo Cardoso', '101.202.303-07', 'Auxiliar de Frota', '(62) 98200-0007', '2023-11-05'),
('Fernanda Cunha', '101.202.303-08', 'Atendente', '(62) 98200-0008', '2025-02-01'),
('Gustavo Vieira', '101.202.303-09', 'Auxiliar de Frota', '(62) 98200-0009', '2025-04-18'),
('Beatriz Farias', '101.202.303-10', 'Atendente', '(62) 98200-0010', '2025-07-01');

INSERT INTO locacoes (id_cliente, id_veiculo, id_funcionario, data_retirada, data_prevista_devolucao, data_devolucao, valor_total, status_locacao) VALUES
(1, 1, 1, '2026-01-05', '2026-01-08', '2026-01-08', 360.00, 'Finalizada'),
(2, 2, 2, '2026-01-10', '2026-01-15', '2026-01-15', 650.00, 'Finalizada'),
(3, 3, 1, '2026-02-01', '2026-02-05', '2026-02-05', 720.00, 'Finalizada'),
(4, 4, 3, '2026-02-10', '2026-02-12', '2026-02-12', 440.00, 'Finalizada'),
(1, 5, 2, '2026-03-01', '2026-03-06', '2026-03-06', 750.00, 'Finalizada'),
(5, 6, 4, '2026-03-10', '2026-03-14', '2026-03-14', 1000.00, 'Finalizada'),
(6, 7, 5, '2026-04-01', '2026-04-04', NULL, 420.00, 'Ativa'),
(7, 8, 3, '2026-04-02', '2026-04-07', NULL, 950.00, 'Ativa'),
(8, 9, 6, '2026-04-05', '2026-04-08', NULL, 840.00, 'Cancelada'),
(9, 1, 1, '2026-04-10', '2026-04-12', '2026-04-12', 240.00, 'Finalizada');

INSERT INTO pagamentos (id_locacao, data_pagamento, valor_pago, forma_pagamento, status_pagamento) VALUES
(1, '2026-01-08', 360.00, 'PIX', 'Pago'),
(2, '2026-01-15', 650.00, 'Cartão de Crédito', 'Pago'),
(3, '2026-02-05', 720.00, 'Cartão de Débito', 'Pago'),
(4, '2026-02-12', 440.00, 'PIX', 'Pago'),
(5, '2026-03-06', 750.00, 'Dinheiro', 'Pago'),
(6, '2026-03-14', 1000.00, 'Cartão de Crédito', 'Pago'),
(7, '2026-04-01', 420.00, 'PIX', 'Pendente'),
(8, '2026-04-02', 950.00, 'Cartão de Crédito', 'Pendente'),
(9, '2026-04-05', 840.00, 'PIX', 'Cancelado'),
(10, '2026-04-12', 240.00, 'PIX', 'Pago'),
(10, '2026-04-12', 240.00, 'PIX', 'Pago');
