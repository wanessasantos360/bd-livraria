-- 8. Valor total gasto por cada cliente, ordenado do maior para o menor. Apenas clientes com ao menos um pedido.

SELECT
    cl.nome                                        AS cliente,
    SUM(ip.quantidade * ip.preco_unitario)         AS total_gasto
FROM cliente cl
JOIN pedido      p  ON p.id_cliente  = cl.id_cliente
JOIN item_pedido ip ON ip.id_pedido  = p.id_pedido
GROUP BY cl.id_cliente, cl.nome
ORDER BY total_gasto DESC;