CREATE DATABASE db_curso_da_minha_vida;

USE db_curso_da_minha_vida;

CREATE TABLE tb_categorias (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    descricao VARCHAR(100)
);

INSERT INTO tb_categorias (nome, descricao) VALUES
("Programação", "Cursos de desenvolvimento de software"),
("Java", "Cursos focados em Java"),
("Front-end", "Cursos de interface e UX"),
("Back-end", "Cursos de servidor e APIs"),
("Dados", "Cursos de dados e analytics");

CREATE TABLE tb_cursos (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    carga_horaria INT,
    nivel VARCHAR(30),
    valor DECIMAL(8,2),
    categoria_id BIGINT,
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

INSERT INTO tb_cursos (nome, carga_horaria, nivel, valor, categoria_id) VALUES
("Java do Zero ao Avançado", 120, "Avançado", 950.00, 2),
("Java Básico", 60, "Iniciante", 550.00, 2),
("JavaScript Completo", 100, "Intermediário", 800.00, 1),
("Front-end com React", 90, "Intermediário", 700.00, 3),
("Back-end com Node.js", 110, "Avançado", 980.00, 4),
("Banco de Dados SQL", 70, "Intermediário", 650.00, 5),
("Lógica de Programação", 50, "Iniciante", 450.00, 1),
("Java para Web", 80, "Intermediário", 720.00, 2);

SELECT * FROM tb_cursos
WHERE valor > 500.00;

SELECT * FROM tb_cursos
WHERE valor BETWEEN 600.00 AND 1000.00;

SELECT * FROM tb_cursos
WHERE nome LIKE "%J%";

SELECT 
    c.nome AS curso,
    c.carga_horaria,
    c.nivel,
    c.valor,
    cat.nome AS categoria
FROM tb_cursos c
INNER JOIN tb_categorias cat
ON c.categoria_id = cat.id;

SELECT 
    c.nome AS curso,
    c.valor,
    cat.nome AS categoria
FROM tb_cursos c
INNER JOIN tb_categorias cat
ON c.categoria_id = cat.id
WHERE cat.nome = "Java";