USE pizzanet;

DELIMITER $$

-- =====================================================
-- 1. FUNCIONARIO
-- =====================================================

DROP FUNCTION IF EXISTS incluir_funcionario$$

CREATE FUNCTION incluir_funcionario(
    p_nome VARCHAR(100),
    p_funcao VARCHAR(20)
)
RETURNS INT
NOT DETERMINISTIC
MODIFIES SQL DATA
BEGIN
    INSERT INTO funcionario (nome, funcao)
    VALUES (p_nome, p_funcao);

    RETURN LAST_INSERT_ID();
END$$


DROP FUNCTION IF EXISTS atualizar_funcionario$$

CREATE FUNCTION atualizar_funcionario(
    p_id_funcionario INT,
    p_nome VARCHAR(100),
    p_funcao VARCHAR(20)
)
RETURNS INT
NOT DETERMINISTIC
MODIFIES SQL DATA
BEGIN
    UPDATE funcionario
    SET nome = p_nome,
        funcao = p_funcao
    WHERE id_funcionario = p_id_funcionario;

    RETURN ROW_COUNT();
END$$


DROP FUNCTION IF EXISTS excluir_funcionario$$

CREATE FUNCTION excluir_funcionario(
    p_id_funcionario INT
)
RETURNS INT
NOT DETERMINISTIC
MODIFIES SQL DATA
BEGIN
    UPDATE funcionario
    SET ativo = FALSE
    WHERE id_funcionario = p_id_funcionario;

    RETURN ROW_COUNT();
END$$


-- =====================================================
-- 2. SABOR
-- =====================================================

DELIMITER ;

DELIMITER $$

CREATE FUNCTION incluir_sabor(
    p_nome VARCHAR(60),
    p_categoria VARCHAR(30),
    p_valor_fatia DECIMAL(10,2)
)
RETURNS INT
NOT DETERMINISTIC
MODIFIES SQL DATA
BEGIN
    INSERT INTO sabor (nome, categoria, valor_fatia)
    VALUES (p_nome, p_categoria, p_valor_fatia);

    RETURN LAST_INSERT_ID();
END$$


DROP FUNCTION IF EXISTS atualizar_sabor$$

CREATE FUNCTION atualizar_sabor(
    p_id_sabor INT,
    p_nome VARCHAR(60),
    p_categoria VARCHAR(30),
    p_valor_fatia DECIMAL(10,2)
)
RETURNS INT
NOT DETERMINISTIC
MODIFIES SQL DATA
BEGIN
    UPDATE sabor
    SET nome = p_nome,
        categoria = p_categoria,
        valor_fatia = p_valor_fatia
    WHERE id_sabor = p_id_sabor;

    RETURN ROW_COUNT();
END$$


DROP FUNCTION IF EXISTS excluir_sabor$$

CREATE FUNCTION excluir_sabor(
    p_id_sabor INT
)
RETURNS INT
NOT DETERMINISTIC
MODIFIES SQL DATA
BEGIN
    UPDATE sabor
    SET ativo = FALSE
    WHERE id_sabor = p_id_sabor;

    RETURN ROW_COUNT();
END$$


-- =====================================================
-- 3. BEBIDA
-- =====================================================

DROP FUNCTION IF EXISTS incluir_bebida$$

CREATE FUNCTION incluir_bebida(
    p_nome VARCHAR(60),
    p_valor DECIMAL(10,2),
    p_tipo VARCHAR(30)
)
RETURNS INT
NOT DETERMINISTIC
MODIFIES SQL DATA
BEGIN
    INSERT INTO bebida (nome, valor, tipo)
    VALUES (p_nome, p_valor, p_tipo);

    RETURN LAST_INSERT_ID();
END$$


DROP FUNCTION IF EXISTS atualizar_bebida$$

CREATE FUNCTION atualizar_bebida(
    p_id_bebida INT,
    p_nome VARCHAR(60),
    p_valor DECIMAL(10,2),
    p_tipo VARCHAR(30)
)
RETURNS INT
NOT DETERMINISTIC
MODIFIES SQL DATA
BEGIN
    UPDATE bebida
    SET nome = p_nome,
        valor = p_valor,
        tipo = p_tipo
    WHERE id_bebida = p_id_bebida;

    RETURN ROW_COUNT();
END$$


DROP FUNCTION IF EXISTS excluir_bebida$$

CREATE FUNCTION excluir_bebida(
    p_id_bebida INT
)
RETURNS INT
NOT DETERMINISTIC
MODIFIES SQL DATA
BEGIN
    UPDATE bebida
    SET ativo = FALSE
    WHERE id_bebida = p_id_bebida;

    RETURN ROW_COUNT();
END$$


-- =====================================================
-- 4. CLIENTE
-- =====================================================

DROP FUNCTION IF EXISTS incluir_cliente$$

CREATE FUNCTION incluir_cliente(
    p_nome VARCHAR(100),
    p_celular VARCHAR(20),
    p_endereco VARCHAR(150),
    p_cidade VARCHAR(60),
    p_cep VARCHAR(9)
)
RETURNS INT
NOT DETERMINISTIC
MODIFIES SQL DATA
BEGIN
    INSERT INTO cliente (
        nome,
        celular,
        endereco,
        cidade,
        cep
    )
    VALUES (
        p_nome,
        p_celular,
        p_endereco,
        p_cidade,
        p_cep
    );

    RETURN LAST_INSERT_ID();
END$$


DROP FUNCTION IF EXISTS atualizar_cliente$$

CREATE FUNCTION atualizar_cliente(
    p_id_cliente INT,
    p_nome VARCHAR(100),
    p_celular VARCHAR(20),
    p_endereco VARCHAR(150),
    p_cidade VARCHAR(60),
    p_cep VARCHAR(9)
)
RETURNS INT
NOT DETERMINISTIC
MODIFIES SQL DATA
BEGIN
    UPDATE cliente
    SET nome = p_nome,
        celular = p_celular,
        endereco = p_endereco,
        cidade = p_cidade,
        cep = p_cep
    WHERE id_cliente = p_id_cliente;

    RETURN ROW_COUNT();
END$$


DROP FUNCTION IF EXISTS excluir_cliente$$

CREATE FUNCTION excluir_cliente(
    p_id_cliente INT
)
RETURNS INT
NOT DETERMINISTIC
MODIFIES SQL DATA
BEGIN
    UPDATE cliente
    SET ativo = FALSE
    WHERE id_cliente = p_id_cliente;

    RETURN ROW_COUNT();
END$$


-- =====================================================
-- 5. PEDIDO
-- =====================================================

DROP FUNCTION IF EXISTS incluir_pedido$$

CREATE FUNCTION incluir_pedido(
    p_valor_total DECIMAL(10,2),
    p_id_cliente INT,
    p_id_pizzaiolo INT,
    p_id_entregador INT
)
RETURNS INT
NOT DETERMINISTIC
MODIFIES SQL DATA
BEGIN
    INSERT INTO pedido (
        valor_total,
        id_cliente,
        id_pizzaiolo,
        id_entregador
    )
    VALUES (
        p_valor_total,
        p_id_cliente,
        p_id_pizzaiolo,
        p_id_entregador
    );

    RETURN LAST_INSERT_ID();
END$$


DROP FUNCTION IF EXISTS atualizar_pedido$$

CREATE FUNCTION atualizar_pedido(
    p_id_pedido INT,
    p_valor_total DECIMAL(10,2),
    p_id_cliente INT,
    p_id_pizzaiolo INT,
    p_id_entregador INT
)
RETURNS INT
NOT DETERMINISTIC
MODIFIES SQL DATA
BEGIN
    UPDATE pedido
    SET valor_total = p_valor_total,
        id_cliente = p_id_cliente,
        id_pizzaiolo = p_id_pizzaiolo,
        id_entregador = p_id_entregador
    WHERE id_pedido = p_id_pedido;

    RETURN ROW_COUNT();
END$$


DROP FUNCTION IF EXISTS excluir_pedido$$

CREATE FUNCTION excluir_pedido(
    p_id_pedido INT
)
RETURNS INT
NOT DETERMINISTIC
MODIFIES SQL DATA
BEGIN
    UPDATE pedido
    SET ativo = FALSE
    WHERE id_pedido = p_id_pedido;

    RETURN ROW_COUNT();
END$$


-- =====================================================
-- 6. PIZZA
-- =====================================================

DROP FUNCTION IF EXISTS incluir_pizza$$

CREATE FUNCTION incluir_pizza(
    p_qtd_fatias INT,
    p_valor DECIMAL(10,2),
    p_id_pedido INT
)
RETURNS INT
NOT DETERMINISTIC
MODIFIES SQL DATA
BEGIN
    INSERT INTO pizza (
        qtd_fatias,
        valor,
        id_pedido
    )
    VALUES (
        p_qtd_fatias,
        p_valor,
        p_id_pedido
    );

    RETURN LAST_INSERT_ID();
END$$


DROP FUNCTION IF EXISTS atualizar_pizza$$

CREATE FUNCTION atualizar_pizza(
    p_id_pizza INT,
    p_qtd_fatias INT,
    p_valor DECIMAL(10,2),
    p_id_pedido INT
)
RETURNS INT
NOT DETERMINISTIC
MODIFIES SQL DATA
BEGIN
    UPDATE pizza
    SET qtd_fatias = p_qtd_fatias,
        valor = p_valor,
        id_pedido = p_id_pedido
    WHERE id_pizza = p_id_pizza;

    RETURN ROW_COUNT();
END$$


DROP FUNCTION IF EXISTS excluir_pizza$$

CREATE FUNCTION excluir_pizza(
    p_id_pizza INT
)
RETURNS INT
NOT DETERMINISTIC
MODIFIES SQL DATA
BEGIN
    UPDATE pizza
    SET ativo = FALSE
    WHERE id_pizza = p_id_pizza;

    RETURN ROW_COUNT();
END$$


-- =====================================================
-- 7. PEDIDO_BEBIDA
-- =====================================================

DROP FUNCTION IF EXISTS incluir_pedido_bebida$$

CREATE FUNCTION incluir_pedido_bebida(
    p_id_pedido INT,
    p_id_bebida INT,
    p_quantidade INT
)
RETURNS INT
NOT DETERMINISTIC
MODIFIES SQL DATA
BEGIN
    INSERT INTO pedido_bebida (
        id_pedido,
        id_bebida,
        quantidade
    )
    VALUES (
        p_id_pedido,
        p_id_bebida,
        p_quantidade
    );

    RETURN ROW_COUNT();
END$$


DROP FUNCTION IF EXISTS atualizar_pedido_bebida$$

CREATE FUNCTION atualizar_pedido_bebida(
    p_id_pedido INT,
    p_id_bebida INT,
    p_quantidade INT
)
RETURNS INT
NOT DETERMINISTIC
MODIFIES SQL DATA
BEGIN
    UPDATE pedido_bebida
    SET quantidade = p_quantidade
    WHERE id_pedido = p_id_pedido
      AND id_bebida = p_id_bebida;

    RETURN ROW_COUNT();
END$$


DROP FUNCTION IF EXISTS excluir_pedido_bebida$$

CREATE FUNCTION excluir_pedido_bebida(
    p_id_pedido INT,
    p_id_bebida INT
)
RETURNS INT
NOT DETERMINISTIC
MODIFIES SQL DATA
BEGIN
    UPDATE pedido_bebida
    SET ativo = FALSE
    WHERE id_pedido = p_id_pedido
      AND id_bebida = p_id_bebida;

    RETURN ROW_COUNT();
END$$

DELIMITER ;