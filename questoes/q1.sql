-- 1. Liste todos os livros com preço acima de R$ 40,00, ordenados do mais caro para o mais barato.

SELECT
    titulo,
    preco
FROM livro
WHERE preco > 40.00
ORDER BY preco DESC;