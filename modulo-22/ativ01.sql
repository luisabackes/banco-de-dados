CREATE DATABASE db_rh;

USE db_rh;

CREATE TABLE colaboradores (
    id BIGINT AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    cargo VARCHAR(50) NOT NULL,
    setor VARCHAR(50) NOT NULL,
    salario DECIMAL(10,2) NOT NULL,
    data_admissao DATE NOT NULL,
    PRIMARY KEY (id)
);

INSERT INTO colaboradores (nome, cargo, setor, salario, data_admissao) VALUES
("Ana Souza", "Assistente Administrativo", "RH", 1800.00, "2022-03-10"),
("Carlos Lima", "Analista de Sistemas", "TI", 3500.00, "2021-07-15"),
("Mariana Alves", "Recrutadora", "RH", 2200.00, "2023-01-20"),
("João Pereira", "Auxiliar de Escritório", "Financeiro", 1900.00, "2022-09-05"),
("Fernanda Rocha", "Coordenadora", "TI", 4800.00, "2020-11-30");

SELECT * FROM colaboradores
WHERE salario > 2000;

SELECT * FROM colaboradores
WHERE salario < 2000;

UPDATE colaboradores
SET salario = 2100.00
WHERE id = 1;