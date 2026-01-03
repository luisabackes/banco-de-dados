CREATE DATABASE db_cidade_das_carnes;

USE db_cidade_das_carnes;

CREATE TABLE tb_categorias (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    descricao VARCHAR(100)
);

INSERT INTO tb_categorias (nome, descricao) VALUES
("Bovina", "Carnes de boi"),
("Suína", "Carnes de porco"),
("Aves", "Frango e derivados"),
("Embutidos", "Linguiças e salsichas"),
("Exóticas", "Carnes especiais");

CREATE TABLE tb_produtos (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    peso_kg DECIMAL(5,2),
    valor DECIMAL(7,2),
    estoque INT,
    categoria_id BIGINT,
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

INSERT INTO tb_produtos (nome, peso_kg, valor, estoque, categoria_id) VALUES
("Picanha", 1.00, 120.00, 20, 1),
("Alcatra", 1.00, 85.00, 25, 1),
("Costela Suína", 1.20, 65.00, 18, 2),
("Bacon", 0.80, 55.00, 30, 2),
("Coxa de Frango", 1.00, 35.00, 40, 3),
("Linguiça Calabresa", 1.00, 58.00, 22, 4),
("Coração de Frango", 1.00, 52.00, 15, 3),
("Carne de Cordeiro", 1.00, 145.00, 10, 5);

SELECT * FROM tb_produtos
WHERE valor > 50.00;

SELECT * FROM tb_produtos
WHERE valor BETWEEN 50.00 AND 150.00;

SELECT * FROM tb_produtos
WHERE nome LIKE "%C%";

SELECT 
    p.nome,
    p.peso_kg,
    p.valor,
    p.estoque,
    c.nome AS categoria
FROM tb_produtos p
INNER JOIN tb_categorias c
ON p.categoria_id = c.id;

SELECT 
    p.nome,
    p.valor,
    c.nome AS categoria
FROM tb_produtos p
INNER JOIN tb_categorias c
ON p.categoria_id = c.id
WHERE c.nome = "Aves";