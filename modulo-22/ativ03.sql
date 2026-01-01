CREATE DATABASE db_escola;

USE db_escola;

CREATE TABLE estudantes (
    id BIGINT AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    idade INT NOT NULL,
    turma VARCHAR(20) NOT NULL,
    nota DECIMAL(4,2) NOT NULL,
    matricula_ativa BOOLEAN NOT NULL,
    PRIMARY KEY (id)
);

INSERT INTO estudantes (nome, idade, turma, nota, matricula_ativa) VALUES
("Ana Martins", 15, "1A", 8.5, true),
("Bruno Souza", 16, "1B", 6.8, true),
("Carla Nunes", 15, "1A", 7.2, true),
("Diego Rocha", 17, "2A", 5.9, true),
("Eduarda Lima", 16, "2B", 9.0, true),
("Felipe Costa", 15, "1C", 6.5, true),
("Gabriela Alves", 17, "3A", 8.1, true),
("Henrique Pires", 18, "3B", 7.0, true);

SELECT * FROM estudantes
WHERE nota > 7.0;

SELECT * FROM estudantes
WHERE nota < 7.0;

UPDATE estudantes
SET nota = 7.5
WHERE id = 2;
