--2. Mostre os pedidos com status 'entregue' feitos a partir de novembro de 2024.

SELECT
    id_pedido,
    id_cliente,
    data_pedido,
    status
FROM pedido
WHERE status = 'entregue'
  AND data_pedido >= '2024-11-01'
ORDER BY data_pedido;