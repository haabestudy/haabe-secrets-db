-- Criar tabela produtos
CREATE TABLE produtos (
    id_produto INT PRIMARY KEY,
    nome_produto VARCHAR(100),
    descricao VARCHAR(255),
    preco DECIMAL(6,2),
    estoque INT
);

-- Inserir registros na tabela produtos
INSERT INTO produtos VALUES (1, 'Pijama Rosa Floral', 'Pijama feminino leve e confortável', 89.90, 20);
INSERT INTO produtos VALUES (2, 'Pijama Azul Cetim', 'Pijama elegante em cetim azul', 129.50, 15);
INSERT INTO produtos VALUES (3, 'Pijama Cinza Algodão', 'Pijama casual de algodão', 69.90, 30);

-- Criar tabela pedidos
CREATE TABLE pedidos (
    id_pedido INT PRIMARY KEY,
    cliente_nome VARCHAR(100),
    id_produto INT,
    quantidade INT,
    data_pedido DATE,
    FOREIGN KEY (id_produto) REFERENCES produtos(id_produto)
);

-- Inserir registros na tabela pedidos
INSERT INTO pedidos VALUES (1, 'Ana Silva', 1, 2, '2025-11-01');
INSERT INTO pedidos VALUES (2, 'Carla Souza', 3, 1, '2025-11-02');
INSERT INTO pedidos VALUES (3, 'Maria Oliveira', 2, 1, '2025-11-02');
