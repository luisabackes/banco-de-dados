CREATE DATABASE db_generation_game_online;

USE db_generation_game_online;

CREATE TABLE tb_classes (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    tipo_arma VARCHAR(50),
    descricao VARCHAR(100)
);

INSERT INTO tb_classes (nome, tipo_arma, descricao) VALUES
("Guerreiro", "Espada", "Combate corpo a corpo"),
("Arqueiro", "Arco", "Ataques à distância"),
("Mago", "Cajado", "Magias elementais"),
("Assassino", "Adagas", "Ataque rápido e furtivo"),
("Paladino", "Martelo", "Defesa e suporte");

CREATE TABLE tb_personagens (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    nivel INT,
    poder_ataque INT,
    poder_defesa INT,
    classe_id BIGINT,
    FOREIGN KEY (classe_id) REFERENCES tb_classes(id)
);

INSERT INTO tb_personagens (nome, nivel, poder_ataque, poder_defesa, classe_id) VALUES
("Carlos", 10, 2500, 1800, 1),
("Cecilia", 12, 2200, 1500, 2),
("Bruno", 8, 1800, 1200, 3),
("Camila", 15, 3000, 2000, 1),
("Lucas", 7, 1600, 1000, 4),
("Clara", 20, 3500, 2500, 5),
("Rafael", 9, 1900, 1700, 2),
("Caio", 11, 2100, 1400, 3);

SELECT * FROM tb_personagens
WHERE poder_ataque > 2000;

SELECT * FROM tb_personagens
WHERE poder_defesa BETWEEN 1000 AND 2000;

SELECT * FROM tb_personagens
WHERE nome LIKE "%C%";

SELECT 
    p.nome,
    p.nivel,
    p.poder_ataque,
    p.poder_defesa,
    c.nome AS classe,
    c.tipo_arma
FROM tb_personagens p
INNER JOIN tb_classes c
ON p.classe_id = c.id;

SELECT 
    p.nome,
    p.nivel,
    p.poder_ataque,
    p.poder_defesa,
    c.nome AS classe
FROM tb_personagens p
INNER JOIN tb_classes c
ON p.classe_id = c.id
WHERE c.nome = "Arqueiro";