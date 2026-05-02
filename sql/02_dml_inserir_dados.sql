INSERT INTO autor (nome, nacionalidade) VALUES
    ('Machado de Assis',  'Brasileira'),
    ('George Orwell',     'Britânica'),
    ('Clarice Lispector', 'Brasileira');

-- 3 Categorias
INSERT INTO categoria (nome, descricao) VALUES
    ('Romance',        'Narrativas ficcionais com foco em relações humanas'),
    ('Distopia',       'Obras que retratam sociedades futuras opressivas'),
    ('Conto',          'Narrativas curtas com desfecho impactante');

-- 6 Livros (ligados a autores e categorias)
INSERT INTO livro (titulo, preco, ano_publicacao, id_autor, id_categoria) VALUES
    ('Dom Casmurro',                  39.90, 1899, 1, 1),
    ('Memórias Póstumas de Brás Cubas',45.00, 1881, 1, 1),
    ('1984',                          49.90, 1949, 2, 2),
    ('A Revolução dos Bichos',        35.50, 1945, 2, 2),
    ('A Hora da Estrela',             42.00, 1977, 3, 1),
    ('Laços de Família',              38.00, 1960, 3, 3);

-- 4 Clientes
INSERT INTO cliente (nome, email, cidade) VALUES
    ('Ana Lima',      'ana@email.com',     'Recife'),
    ('João Melo',     'joao@email.com',    'São Paulo'),
    ('Carla Dias',    'carla@email.com',   'Belo Horizonte'),
    ('Bruno Souza',   'bruno@email.com',   'Curitiba');

-- 4 Pedidos (com status variados — ao menos um 'entregue')
INSERT INTO pedido (data_pedido, status, id_cliente) VALUES
    ('2024-11-10', 'entregue',    1),
    ('2024-12-01', 'enviado',     2),
    ('2025-01-15', 'pendente',    3),
    ('2025-02-20', 'processando', 4);

-- Itens de pedido (pedidos 1 e 2 têm mais de um livro)
INSERT INTO item_pedido (id_pedido, id_livro, quantidade, preco_unitario) VALUES
    -- Pedido 1 (Ana) — 2 livros
    (1, 1, 1, 39.90),
    (1, 3, 1, 49.90),
    -- Pedido 2 (João) — 3 livros
    (2, 2, 1, 45.00),
    (2, 4, 2, 35.50),
    (2, 5, 1, 42.00),
    -- Pedido 3 (Carla) — 1 livro
    (3, 6, 1, 38.00),
    -- Pedido 4 (Bruno) — 2 livros
    (4, 3, 1, 49.90),
    (4, 1, 1, 39.90);