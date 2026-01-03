CREATE DATABASE db_pizzaria_legal;

USE db_pizzaria_legal;

CREATE TABLE tb_categorias (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    descricao VARCHAR(100)
);

INSERT INTO tb_categorias (nome, descricao) VALUES
("Tradicional", "Pizzas clássicas"),
("Especial", "Pizzas especiais da casa"),
("Premium", "Ingredientes selecionados"),
("Doce", "Pizzas doces"),
("Vegetariana", "Sem carne");

CREATE TABLE tb_pizzas (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    tamanho VARCHAR(20),
    valor DECIMAL(6,2),
    ingredientes VARCHAR(150),
    categoria_id BIGINT,
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

INSERT INTO tb_pizzas (nome, tamanho, valor, ingredientes, categoria_id) VALUES
("Margherita", "Grande", 48.00, "Molho, mussarela, tomate, manjericão", 1),
("Calabresa", "Grande", 45.00, "Calabresa, cebola, mussarela", 1),
("Moda da Casa", "Grande", 65.00, "Presunto, ovo, cebola, bacon", 2),
("Quatro Queijos", "Grande", 70.00, "Mussarela, gorgonzola, parmesão, provolone", 3),
("Chocolate", "Média", 55.00, "Chocolate ao leite", 4),
("Morango com Chocolate", "Média", 75.00, "Chocolate, morango", 4),
("Vegetariana", "Grande", 60.00, "Legumes, mussarela", 5),
("Mussarela", "Grande", 42.00, "Mussarela, molho de tomate", 1);

SELECT * FROM tb_pizzas
WHERE valor > 45.00;

SELECT * FROM tb_pizzas
WHERE valor BETWEEN 50.00 AND 100.00;

SELECT * FROM tb_pizzas
WHERE nome LIKE "%M%";

SELECT 
    p.nome,
    p.tamanho,
    p.valor,
    p.ingredientes,
    c.nome AS categoria
FROM tb_pizzas p
INNER JOIN tb_categorias c
ON p.categoria_id = c.id;

SELECT 
    p.nome,
    p.tamanho,
    p.valor,
    c.nome AS categoria
FROM tb_pizzas p
INNER JOIN tb_categorias c
ON p.categoria_id = c.id
WHERE c.nome = "Doce";