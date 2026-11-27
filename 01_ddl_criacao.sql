-- ============================================================================
-- PROJETO A3: SISTEMA DE LOCADORA DE VIDEOGAMES
-- ARQUIVO 01: DDL (Data Definition Language) - Criação do Banco e Tabelas
-- ============================================================================

CREATE DATABASE IF NOT EXISTS locadora_videogames;
USE locadora_videogames;

-- 1. Tabela de Endereços (Isolada para garantir a 3ª Forma Normal)
CREATE TABLE endereco (
    id_endereco INT AUTO_INCREMENT PRIMARY KEY,
    rua VARCHAR(150) NOT NULL,
    numero VARCHAR(10) NOT NULL,
    bairro VARCHAR(100) NOT NULL,
    cidade VARCHAR(100) NOT NULL,
    estado VARCHAR(2) NOT NULL
);

-- 2. Tabela de Filiais da Locadora
CREATE TABLE filial (
    id_filial INT AUTO_INCREMENT PRIMARY KEY,
    id_endereco INT NOT NULL,
    nome VARCHAR(100) NOT NULL,
    telefone VARCHAR(15) NOT NULL,
    CONSTRAINT fk_filial_endereco FOREIGN KEY (id_endereco) REFERENCES endereco(id_endereco)
);

-- 3. Tabela de Clientes (Com restrições UNIQUE para evitar duplicidade)
CREATE TABLE cliente (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    id_endereco INT NOT NULL,
    nome VARCHAR(100) NOT NULL,
    cpf VARCHAR(14) NOT NULL UNIQUE,
    telefone VARCHAR(15),
    email VARCHAR(100) UNIQUE,
    CONSTRAINT fk_cliente_endereco FOREIGN KEY (id_endereco) REFERENCES endereco(id_endereco)
);

-- 4. Tabela de Consoles / Acervo (Com validações CHECK)
CREATE TABLE console (
    id_console INT AUTO_INCREMENT PRIMARY KEY,
    id_filial INT NOT NULL,
    modelo VARCHAR(50) NOT NULL,
    numero_serie VARCHAR(50) NOT NULL UNIQUE,
    valor_diaria DECIMAL(8, 2) NOT NULL CHECK (valor_diaria > 0),
    status VARCHAR(20) DEFAULT 'Disponivel' CHECK (status IN ('Disponivel', 'Alugado', 'Manutencao')),
    CONSTRAINT fk_console_filial FOREIGN KEY (id_filial) REFERENCES filial(id_filial)
);

-- 5. Tabela de Locação (Cabeçalho da Transação)
CREATE TABLE locacao (
    id_locacao INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    id_filial INT NOT NULL,
    data_locacao DATETIME DEFAULT CURRENT_TIMESTAMP,
    data_devolucao_prevista DATE NOT NULL,
    valor_total DECIMAL(10, 2) DEFAULT 0.00,
    CONSTRAINT fk_locacao_cliente FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente),
    CONSTRAINT fk_locacao_filial FOREIGN KEY (id_filial) REFERENCES filial(id_filial)
);

-- 6. Tabela de Item da Locação (Entidade Associativa N:N)
CREATE TABLE item_locacao (
    id_item INT AUTO_INCREMENT PRIMARY KEY,
    id_locacao INT NOT NULL,
    id_console INT NOT NULL,
    preco_diaria_aplicado DECIMAL(8, 2) NOT NULL,
    CONSTRAINT fk_item_locacao FOREIGN KEY (id_locacao) REFERENCES locacao(id_locacao) ON DELETE CASCADE,
    CONSTRAINT fk_item_console FOREIGN KEY (id_console) REFERENCES console(id_console)
);