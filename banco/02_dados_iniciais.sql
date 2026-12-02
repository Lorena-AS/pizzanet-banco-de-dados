
-- Clientes
INSERT INTO cliente (nome, celular, endereco, cidade, cep) VALUES
('Fernanda Torres', '(11) 91234-5601', 'Rua das Acácias, 120', 'Mogi das Cruzes', '08730-010'),
('Amanda Ferreira', '(11) 91234-5602', 'Av. Francisco Ferreira Lopes, 450', 'Mogi das Cruzes', '08710-420'),
('Julio Farias', '(11) 91234-5603', 'Rua Dr. Deodato Wertheimer, 88', 'Mogi das Cruzes', '08780-110'),
('Marcos Valle', '(11) 91234-5604', 'Rua Cabo Diogo Oliver, 35', 'Mogi das Cruzes', '08745-300'),
('Felipe Amaro', '(11) 91234-5605', 'Rua Barão de Jaceguai, 210', 'Mogi das Cruzes', '08710-100');

-- Funcionários
INSERT INTO funcionario (nome, funcao) VALUES
('Carlos', 'pizzaiolo'),
('Bruna', 'pizzaiolo'),
('Rafael', 'entregador'),
('Tiago', 'entregador'),
('Camila', 'entregador');

-- Sabores
INSERT INTO sabor (nome, categoria, valor_fatia) VALUES
('Margherita', 'Tradicionais', 7.50),
('Calabresa', 'Tradicionais', 7.00),
('Frango com Catupiry', 'Tradicionais', 7.50),
('Búfala com Rúcula', 'Especiais', 9.50),
('Pepperoni', 'Especiais', 8.50),
('Vegetariana da Horta', 'Vegetarianos', 8.00),
('Quatro Queijos','Especiais', 8.50);

-- Bebidas
INSERT INTO bebida (nome, valor, tipo) VALUES
('Pilsen 600 ml', 24.00, 'Cerveja'),
('IPA 600 ml', 28.00, 'Cerveja'),
('Weiss 600 ml', 26.00, 'Cerveja'),
('Red Ale 600 ml', 26.00, 'Cerveja'),
('Guaraná 2 L', 12.00, 'Refrigerante'),
('Suco de uva 500 ml', 10.00, 'Suco'),
('Vinho tinto 750 ml', 45.00, 'Vinho');

-- valor_total do pedido = pizzas + bebidas
INSERT INTO pedido (data_hora, valor_total, id_cliente, id_pizzaiolo, id_entregador) VALUES
('2026-11-02 19:42', 193.00, 1, 1, 3),
('2026-11-05 20:15', 38.00, 2, 2, 4),
('2026-11-08 21:03', 96.00, 3, 1, 3),
('2026-11-12 20:30', 108.00, 4, 2, 5),
('2026-11-15 20:00', 119.00, 5, 1, 4),
('2026-11-20 19:50',  76.00, 1, 2, 3);

-- Pizzas: valor = sabor mais caro x fatias
INSERT INTO pizza (qtd_fatias, valor, id_pedido) VALUES
(6, 57.00, 1),   -- Margherita + Búfala (9,50 x 6)
(8, 68.00, 1),   -- 4 sabores, mais caro 8,50 x 8
(4, 28.00, 2),   -- Calabresa (7,00 x 4)
(6, 51.00, 3),   -- Pepperoni + Vegetariana (8,50 x 6)
(8, 60.00, 4),   -- Frango com Catupiry (7,50 x 8)
(6, 51.00, 5);   -- Quatro Queijos + Calabresa (8,50 x 6)

-- Sabores escolhidos
INSERT INTO pizza_sabor (id_pizza, id_sabor) VALUES
(1, 1), (1, 4),
(2, 1), (2, 2), (2, 3), (2, 7),
(3, 2),
(4, 5), (4, 6),
(5, 3),
(6, 2), (6, 7);

-- Bebidas escolhidas
INSERT INTO pedido_bebida (id_pedido, id_bebida, quantidade) VALUES
(1, 2, 2),   -- 2x IPA
(1, 5, 1),   -- 1x Guaraná
(3, 7, 1),   -- 1x Vinho tinto
(4, 1, 2),   -- 2x Pilsen
(5, 5, 1);   -- 1x Guaraná

-- Conferir a quantidade inserida
SELECT 'cliente' AS tabela, COUNT(*) FROM cliente
UNION ALL SELECT 'funcionario', COUNT(*) FROM funcionario
UNION ALL SELECT 'sabor', COUNT(*) FROM sabor
UNION ALL SELECT 'bebida', COUNT(*) FROM bebida
UNION ALL SELECT 'pedido', COUNT(*) FROM pedido
UNION ALL SELECT 'pizza', COUNT(*) FROM pizza
UNION ALL SELECT 'pizza_sabor', COUNT(*) FROM pizza_sabor
UNION ALL SELECT 'pedido_bebida', COUNT(*) FROM pedido_bebida;

