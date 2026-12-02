-- Trigger
DELIMITER $$

CREATE TRIGGER trg_atualizar_valor_pizza
AFTER INSERT ON pizza
FOR EACH ROW
BEGIN
    UPDATE pedido
    SET valor_total = valor_total + NEW.valor
    WHERE id_pedido = NEW.id_pedido;
END$$

DELIMITER ;

-- Checar trigger (SHOW TRIGGERS FROM pizzanet;)

SHOW TRIGGERS FROM pizzanet;

-- View

CREATE OR REPLACE VIEW vw_relatorio_pedidos AS
SELECT
    p.id_pedido,
    p.data_hora,
    c.nome AS nome_cliente,
    f1.nome AS nome_pizzaiolo,
    f2.nome AS nome_entregador,
    p.valor_total,
    p.ativo
FROM pedido p
INNER JOIN cliente c
    ON p.id_cliente = c.id_cliente
LEFT JOIN funcionario f1
    ON p.id_pizzaiolo = f1.id_funcionario
LEFT JOIN funcionario f2
    ON p.id_entregador = f2.id_funcionario;

-- Checar view (SELECT * FROM vw_relatorio_pedidos;)

-- Procedure

DELIMITER $$

CREATE PROCEDURE finalizar_pedido(
    IN p_id_pedido INT,
    IN p_valor_total DECIMAL(10,2)
)
BEGIN
    UPDATE pedido
    SET
        valor_total = p_valor_total,
        ativo = FALSE
    WHERE id_pedido = p_id_pedido;
END$$

DELIMITER ;

-- Checar procedure (CALL finalizar_pedido(1, 193.00);)