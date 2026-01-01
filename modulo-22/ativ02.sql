CREATE DATABASE db_ecommerce;

USE db_ecommerce;

CREATE TABLE produtos (
    id BIGINT AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    categoria VARCHAR(50) NOT NULL,
    descricao VARCHAR(150),
    preco DECIMAL(10,2) NOT NULL,
    estoque INT NOT NULL,
    PRIMARY KEY (id)
);

INSERT INTO produtos (nome, categoria, descricao, preco, estoque) VALUES
("Notebook Dell", "Informática", "Notebook 16GB RAM, SSD 512GB", 4500.00, 10),
("Mouse Sem Fio", "Periféricos", "Mouse óptico sem fio", 120.00, 50),
("Teclado Mecânico", "Periféricos", "Teclado mecânico RGB", 650.00, 20),
("Monitor 24 polegadas", "Informática", "Monitor Full HD", 900.00, 15),
("Fone de Ouvido", "Áudio", "Fone bluetooth", 300.00, 30),
("Smartphone", "Telefonia", "Celular 128GB", 2500.00, 12),
("Cadeira Gamer", "Móveis", "Cadeira ergonômica", 1100.00, 8),
("Webcam HD", "Periféricos", "Webcam para chamadas", 280.00, 25);

SELECT * FROM produtos
WHERE preco > 500;

SELECT * FROM produtos
WHERE preco < 500;

UPDATE produtos
SET preco = 599.90
WHERE id = 3;