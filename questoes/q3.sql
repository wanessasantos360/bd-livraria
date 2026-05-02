--3. Liste os livros que têm estoque entre 5 e 10 unidades E cujo preço é menor que R$ 40,00.

SELECT
    titulo,
    preco,
    estoque
FROM livro
WHERE estoque BETWEEN 5 AND 10
  AND preco < 40.00
ORDER BY estoque;