-- 5. Liste todos os livros com o nome do autor e a categoria, ordenados pelo título.

SELECT
    l.titulo,
    a.nome       AS autor,
    c.descricao  AS categoria
FROM livro l
JOIN autor     a ON l.id_autor     = a.id_autor
JOIN categoria c ON l.id_categoria = c.id_categoria
ORDER BY l.titulo;