-- PizzaNet 

CREATE DATABASE if not exists pizzanet CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE pizzanet;

CREATE TABLE cliente (
    id_cliente  INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    celular VARCHAR(20),
    endereco VARCHAR(150),
    cidade VARCHAR(60),
    cep VARCHAR(9),
    ativo BOOLEAN NOT NULL DEFAULT TRUE
) ENGINE=InnoDB;

CREATE TABLE funcionario (
    id_funcionario INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    funcao VARCHAR(20) NOT NULL
    CHECK (funcao IN ('pizzaiolo', 'entregador')),
    ativo BOOLEAN NOT NULL DEFAULT TRUE
) ENGINE=InnoDB;

CREATE TABLE sabor (
    id_sabor INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(60) NOT NULL,
    categoria VARCHAR(30),
    valor_fatia DECIMAL(10,2) NOT NULL CHECK (valor_fatia >= 0),
    ativo BOOLEAN NOT NULL DEFAULT TRUE
) ENGINE=InnoDB;

CREATE TABLE bebida (
    id_bebida INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(60) NOT NULL,
    valor DECIMAL(10,2) NOT NULL CHECK (valor >= 0),
    tipo VARCHAR(30),
    ativo BOOLEAN NOT NULL DEFAULT TRUE
) ENGINE=InnoDB;

CREATE TABLE pedido (
    id_pedido INT AUTO_INCREMENT PRIMARY KEY,
    data_hora DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    valor_total DECIMAL(10,2) NOT NULL DEFAULT 0,
    id_cliente INT NOT NULL,
    id_pizzaiolo INT,
    id_entregador INT,
    ativo BOOLEAN NOT NULL DEFAULT TRUE,
    CONSTRAINT fk_pedido_id_cliente FOREIGN KEY (id_cliente) REFERENCES cliente (id_cliente),
    CONSTRAINT fk_pedido_id_pizzaiolo FOREIGN KEY (id_pizzaiolo) REFERENCES funcionario (id_funcionario),
    CONSTRAINT fk_pedido_id_entregador FOREIGN KEY (id_entregador) REFERENCES funcionario (id_funcionario)
) ENGINE=InnoDB;

CREATE TABLE pizza (
    id_pizza INT AUTO_INCREMENT PRIMARY KEY,
    qtd_fatias INT NOT NULL CHECK (qtd_fatias IN (4, 6, 8)),
    valor DECIMAL(10,2) NOT NULL CHECK (valor >= 0),
    id_pedido INT NOT NULL,
    ativo BOOLEAN NOT NULL DEFAULT TRUE,
    CONSTRAINT fk_pizza_id_pedido FOREIGN KEY (id_pedido) REFERENCES pedido (id_pedido)
) ENGINE=InnoDB;

-- Pizza x Sabor: de 1 a 4 sabores por pizza
CREATE TABLE pizza_sabor (
    id_pizza INT NOT NULL,
    id_sabor INT NOT NULL,
    PRIMARY KEY (id_pizza, id_sabor),
    CONSTRAINT fk_pizza_sabor_id_pizza FOREIGN KEY (id_pizza) REFERENCES pizza (id_pizza),
    CONSTRAINT fk_pizza_sabor_id_sabor FOREIGN KEY (id_sabor) REFERENCES sabor (id_sabor)
) ENGINE=InnoDB;

CREATE TABLE pedido_bebida (
    id_pedido INT NOT NULL,
    id_bebida INT NOT NULL,
    quantidade INT NOT NULL DEFAULT 1 CHECK (quantidade > 0),
    ativo BOOLEAN NOT NULL DEFAULT TRUE,
    PRIMARY KEY (id_pedido, id_bebida),
    CONSTRAINT fk_pedido_bebida_id_pedido FOREIGN KEY (id_pedido) REFERENCES pedido (id_pedido),
    CONSTRAINT fk_pedido_bebida_id_bebida FOREIGN KEY (id_bebida) REFERENCES bebida (id_bebida)
) ENGINE=InnoDB;

