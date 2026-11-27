-- ============================================================================
-- PROJETO A3: SISTEMA DE LOCADORA DE VIDEOGAMES
-- ARQUIVO 02: DML (Data Manipulation Language) - Povoamento Inicial (LGPD)
-- ============================================================================

USE locadora_videogames;

-- 1. Povoando Endereços
INSERT INTO endereco (rua, numero, bairro, cidade, estado) VALUES
('Rua Central', '100', 'Centro', 'Mossoró', 'RN'),
('Av. das Américas', '500', 'Nova Betânia', 'Mossoró', 'RN'),
('Rua Fictícia A', '10', 'Alto de São Manoel', 'Mossoró', 'RN');

-- 2. Povoando Filiais
INSERT INTO filial (id_endereco, nome, telefone) VALUES
(1, 'Filial Centro', '(84) 98888-0001'),
(2, 'Filial Shopping', '(84) 98888-0002');

-- 3. Povoando Clientes Fictícios (Adequação à LGPD)
INSERT INTO cliente (id_endereco, nome, cpf, telefone, email) VALUES
(3, 'Carlos Eduardo', '000.111.222-33', '(84) 99999-1111', 'carlos.ficticio@email.com'),
(3, 'Mariana Silva', '444.555.666-77', '(84) 99999-2222', 'mariana.ficticia@email.com');

-- 4. Povoando Consoles no Acervo
INSERT INTO console (id_filial, modelo, numero_serie, valor_diaria, status) VALUES
(1, 'PlayStation 5', 'SN-PS5-001', 80.00, 'Alugado'),
(2, 'Nintendo Switch OLED', 'SN-NSW-003', 50.00, 'Alugado'),
(1, 'Xbox Series X', 'SN-XBOX-002', 75.00, 'Disponivel');

-- 5. Povoando Transações de Locação
INSERT INTO locacao (id_cliente, id_filial, data_locacao, data_devolucao_prevista, valor_total) VALUES
(1, 1, '2026-10-25 10:00:00', '2026-10-28', 240.00),
(2, 2, '2026-10-26 14:30:00', '2026-10-27', 50.00);

-- 6. Povoando os Itens das Locações
INSERT INTO item_locacao (id_locacao, id_console, preco_diaria_aplicado) VALUES
(1, 1, 80.00),
(2, 2, 50.00);