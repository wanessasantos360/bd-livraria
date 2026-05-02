-- 7. Liste todos os itens de pedidos com: nome do cliente, título do livro, quantidade e subtotal. Filtre apenas pedidos com status 'entregue'.

SELECT
    cl.nome                                        AS cliente,
    l.titulo                                       AS livro,
    ip.quantidade,
    ip.preco_unitario,
    (ip.quantidade * ip.preco_unitario)            AS subtotal,
    p.status
FROM item_pedido ip
JOIN pedido  p  ON ip.id_pedido  = p.id_pedido
JOIN cliente cl ON p.id_cliente  = cl.id_cliente
JOIN livro   l  ON ip.id_livro   = l.id_livro
WHERE p.status = 'entregue'
ORDER BY cl.nome, l.titulo;