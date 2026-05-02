CREATE TABLE autor (
    id_autor       SERIAL PRIMARY KEY,
    nome           VARCHAR(100) NOT NULL,
    nacionalidade  VARCHAR(60)
);

CREATE TABLE categoria (
    id_categoria  SERIAL PRIMARY KEY,
    nome          VARCHAR(60) NOT NULL,
    descricao     TEXT
);

CREATE TABLE livro (
    id_livro        SERIAL PRIMARY KEY,
    titulo          VARCHAR(150) NOT NULL,
    preco           NUMERIC(8,2) NOT NULL,
    ano_publicacao  INT,
    id_autor        INT NOT NULL REFERENCES autor(id_autor),
    id_categoria    INT NOT NULL REFERENCES categoria(id_categoria),
    estoque         INT NOT NULL DEFAULT 0;
);

CREATE TABLE cliente (
    id_cliente  SERIAL PRIMARY KEY,
    nome        VARCHAR(100) NOT NULL,
    email       VARCHAR(100) UNIQUE NOT NULL,
    cidade      VARCHAR(60)
);

CREATE TABLE pedido (
    id_pedido   SERIAL PRIMARY KEY,
    data_pedido DATE NOT NULL DEFAULT CURRENT_DATE,
    status      VARCHAR(30) NOT NULL DEFAULT 'pendente',
    id_cliente  INT NOT NULL REFERENCES cliente(id_cliente)
);

CREATE TABLE item_pedido (
    id_item         SERIAL PRIMARY KEY,
    id_pedido       INT NOT NULL REFERENCES pedido(id_pedido),
    id_livro        INT NOT NULL REFERENCES livro(id_livro),
    quantidade      INT NOT NULL DEFAULT 1,
    preco_unitario  NUMERIC(8,2) NOT NULL
);