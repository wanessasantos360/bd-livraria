-- 6. Mostre o nome do cliente, a data do pedido e o status de todos os pedidos registrados.

SELECT
    cl.nome        AS cliente,
    p.data_pedido,
    p.status
FROM pedido p
JOIN cliente cl ON p.id_cliente = cl.id_cliente
ORDER BY p.data_pedido;