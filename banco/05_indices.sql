USE pizzanet;

CREATE INDEX idx_pedido_pizzaiolo
ON pedido (id_pizzaiolo);

CREATE INDEX idx_pedido_cliente
ON pedido (id_cliente);

CREATE INDEX idx_pedido_entregador
ON pedido (id_entregador);