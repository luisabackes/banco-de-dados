CREATE DATABASE db_construindo_vidas;

USE db_construindo_vidas;

CREATE TABLE tb_categorias (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    descricao VARCHAR(100)
);

INSERT INTO tb_categorias (nome, descricao) VALUES
("Elétrica", "Materiais elétricos"),
("Hidráulica", "Materiais hidráulicos"),
("Ferramentas", "Ferramentas manuais e elétricas"),
("Construção", "Materiais básicos de obra"),
("Pintura", "Tintas e acessórios");

CREATE TABLE tb_produtos (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    marca VARCHAR(50),
    estoque INT,
    valor DECIMAL(7,2),
    categoria_id BIGINT,
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

INSERT INTO tb_produtos (nome, marca, estoque, valor, categoria_id) VALUES
("Cimento CP II", "Votoran", 100, 45.00, 4),
("Fio Elétrico 10mm", "Prysmian", 80, 120.00, 1),
("Chuveiro Elétrico", "Lorenzetti", 40, 150.00, 1),
("Torneira Cromada", "Deca", 30, 180.00, 2),
("Martelo", "Tramontina", 60, 75.00, 3),
("Serra Circular", "Bosch", 20, 450.00, 3),
("Tinta Acrílica", "Suvinil", 50, 130.00, 5),
("Cano PVC 50mm", "Tigre", 90, 85.00, 2);

SELECT * FROM tb_produtos
WHERE valor > 100.00;

SELECT * FROM tb_produtos
WHERE valor BETWEEN 70.00 AND 150.00;

SELECT * FROM tb_produtos
WHERE nome LIKE "%C%";

SELECT 
    p.nome,
    p.marca,
    p.estoque,
    p.valor,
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
WHERE c.nome = "Hidráulica";