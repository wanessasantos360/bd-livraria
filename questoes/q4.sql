-- 4. Quais clientes não são de Recife?

SELECT
    nome,
    email,
    cidade
FROM cliente
WHERE cidade <> 'Recife'
ORDER BY nome;