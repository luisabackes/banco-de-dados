CREATE DATABASE db_farmacia_bem_estar;

USE db_farmacia_bem_estar;

CREATE TABLE tb_categorias (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    descricao VARCHAR(100)
);

INSERT INTO tb_categorias (nome, descricao) VALUES
("Medicamentos", "Uso controlado e comum"),
("Cosméticos", "Cuidados pessoais"),
("Higiene", "Produtos de higiene pessoal"),
("Vitaminas", "Suplementos e vitaminas"),
("Infantil", "Produtos para bebês e crianças");

CREATE TABLE tb_produtos (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    marca VARCHAR(50),
    quantidade INT,
    valor DECIMAL(6,2),
    categoria_id BIGINT,
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

INSERT INTO tb_produtos (nome, marca, quantidade, valor, categoria_id) VALUES
("Dipirona", "Genérico", 100, 12.00, 1),
("Paracetamol", "Genérico", 80, 10.00, 1),
("Creme Facial", "Nivea", 40, 65.00, 2),
("Shampoo Anticaspa", "Clear", 60, 28.00, 3),
("Vitamina C", "Centrum", 30, 55.00, 4),
("Sabonete Líquido", "Dove", 90, 18.00, 3),
("Pomada Infantil", "Hipoglós", 25, 52.00, 5),
("Protetor Solar", "La Roche", 20, 75.00, 2);

SELECT * FROM tb_produtos
WHERE valor > 50.00;

SELECT * FROM tb_produtos
WHERE valor BETWEEN 5.00 AND 60.00;

SELECT * FROM tb_produtos
WHERE nome LIKE "%C%";

SELECT 
    p.nome,
    p.marca,
    p.quantidade,
    p.valor,
    c.nome AS categoria
FROM tb_produtos p
INNER JOIN tb_categorias c
ON p.categoria_id = c.id;

SELECT 
    p.nome,
    p.marca,
    p.valor,
    c.nome AS categoria
FROM tb_produtos p
INNER JOIN tb_categorias c
ON p.categoria_id = c.id
WHERE c.nome = "Cosméticos";