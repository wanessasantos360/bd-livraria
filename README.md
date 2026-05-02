# Banco de Dados - Livraria Online (PostgreSQL + Docker)

> Atividade desenvolvida para a disciplina de **Banco de Dados**  
> Curso: Sistemas para Internet — Unicap 
> Período: 2026.2
> Aluna: [Wanessa Santos](https://linktr.ee/wanessasantos360)

---

Este projeto sobe um banco **PostgreSQL** em **Docker** para estudar SQL usando o exemplo de uma **livraria online** (autores, categorias, livros, clientes, pedidos e itens de pedido).  
O foco é ter um ambiente fácil de subir/derrubar, com scripts organizados e consultas típicas de um curso inicial de banco de dados.

---

## 1. Pré-requisitos

Antes de começar, você precisa ter instalado

- [Docker Desktop](https://www.docker.com/) instalado e em execução
- [DataGrip](https://www.jetbrains.com/datagrip/) (ou outro cliente SQL)
- [VSCode](https://code.visualstudio.com/)

## 2. Estrutura do Projeto

```bash
bd-postgres-livraria/
├─ docker-compose.yml
└─ questoes/
   ├─ q1.sql
   ├─ q2.sql
   └─ ...
└─ sql/
   ├─ 01_ddl_criar_tabelas.sql
   ├─ 02_dml_inserir_dados.sql
   └─ 03_consultas_exercicios.sql
```

## 3. Subir o PostgreSQL com Docker

Na pasta do projeto (`bd-postgres-livraria`), execute:

```bash
docker-compose up -d
```

Verifique se o container está rodando:

```bash
docker ps
```

Você deve ver um container do PostgreSQL “Up”.

### Configuração padrão do banco

- Host: `localhost`
- Porta: `5432`
- Banco: `meu_banco` (ou o nome que você definiu)
- Usuário: `admin`
- Senha: `admin123`

## 4. Conectar ao banco (DataGrip)

1. Abra o **DataGrip**.
2. Na aba **Database**, clique no botão **+** > **Data Source** > **PostgreSQL**.
3. Preencha os campos:
   - Host: `localhost`
   - Port: `5432`
   - User: `admin`
   - Password: `admin123`
   - Database: `meu_banco`
4. Clique em **Test Connection**:
   - Se o teste for **Successful**, clique em **OK**.

Abra um **Query Console** para esse Data Source. É nele que você vai rodar os scripts abaixo.

## 5. Criação das tabelas (DDL)

Arquivo sugerido: `sql/01_ddl_criar_tabelas.sql`
Execute esse script no DataGrip antes de qualquer INSERT.

## 6. Inserção de dados (DML)

Arquivo sugerido: `sql/02_dml_inserir_dados.sql`
Depois de executar, você pode conferir com:

```sql
SELECT * FROM autor;
SELECT * FROM categoria;
SELECT * FROM livro;
SELECT * FROM cliente;
SELECT * FROM pedido;
SELECT * FROM item_pedido;
```

```
┌──────────┐       ┌──────────────┐       ┌─────────────┐
│  autor   │ 1───N │    livro     │ N───1 │  categoria  │
└──────────┘       └──────────────┘       └─────────────┘
                          │ 1
                          │
                          N
                  ┌──────────────┐
                  │ item_pedido  │
                  └──────────────┘
                          │ N
                          │
                          1
┌──────────┐       ┌──────────────┐
│ cliente  │ 1───N │   pedido     │
└──────────┘       └──────────────┘
```

## 7. Comandos úteis do Docker

Parar os containers:

```bash
$ docker-compose down
```

Parar e remover volumes (apaga os dados do banco):

```bash
$ docker-compose down -v
```

Subir novamente:

```bash
$ docker-compose up -d
```

---

## 8. Erros comuns

- **Erro de coluna não existe (ex.: `estoque`):**  
  Verifique se rodou o DDL da Parte 02 antes dos INSERTs e consultas.
- **Erro de conexão no DataGrip:**  
  Confirme host, porta, usuário, senha e banco de dados (`meu_banco`).

---

## 9. Próximos passos sugeridos

- Criar novas consultas usando `GROUP BY`, `HAVING` e `ORDER BY`
- Experimentar `LEFT JOIN` para ver clientes sem pedidos
- Adicionar novas regras de negócio (ex.: desconto, frete, etc.)