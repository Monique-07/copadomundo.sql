/*
TRABALHO FINAL - BANCO DE DADOS
Tema: Copa do Mundo FIFA 2022

Integrantes:
Diogo Mariano Reis Matos
Monique Lima da Silva
*/

CREATE SCHEMA copa_mundo_2022;
USE copa_mundo_2022;

-- TABELAS

CREATE TABLE paises (
id_pais INT PRIMARY KEY,
nome_pais VARCHAR(100),
sigla_fifa CHAR(3) UNIQUE,
continente VARCHAR(50),
populacao BIGINT,
idioma_oficial VARCHAR(50)
);

CREATE TABLE selecoes (
id_selecao INT PRIMARY KEY,
nome_selecao VARCHAR(100),
id_pais INT,
ranking_fifa INT,
ano_fundacao YEAR,
apelido VARCHAR(100),
FOREIGN KEY (id_pais) REFERENCES paises(id_pais)
);

CREATE TABLE arbitros (
id_arbitro INT PRIMARY KEY,
nome VARCHAR(100),
id_pais INT,
idade INT,
experiencia_anos INT,
categoria_fifa VARCHAR(30),
FOREIGN KEY (id_pais) REFERENCES paises(id_pais)
);

CREATE TABLE fases (
id_fase INT PRIMARY KEY,
nome_fase VARCHAR(50),
ordem_fase INT,
qtd_partidas INT,
descricao VARCHAR(100),
status_fase VARCHAR(20)
);

CREATE TABLE jogadores (
id_jogador INT PRIMARY KEY,
nome VARCHAR(100),
id_selecao INT,
numero_camisa INT,
posicao VARCHAR(30),
data_nascimento DATE,
FOREIGN KEY (id_selecao) REFERENCES selecoes(id_selecao)
);

CREATE TABLE tecnicos (
id_tecnico INT PRIMARY KEY,
nome VARCHAR(100),
id_selecao INT,
nacionalidade VARCHAR(50),
data_nascimento DATE,
tempo_cargo INT,
FOREIGN KEY (id_selecao) REFERENCES selecoes(id_selecao)
);

CREATE TABLE estadios (
id_estadio INT PRIMARY KEY,
nome_estadio VARCHAR(100) UNIQUE,
cidade VARCHAR(100),
capacidade INT,
ano_inauguracao YEAR,
tipo_gramado VARCHAR(50)
);

CREATE TABLE copas (
id_copa INT PRIMARY KEY,
ano_copa YEAR,
pais_sede VARCHAR(100),
qtd_selecoes INT,
campeao VARCHAR(100),
data_inicio DATE
);

CREATE TABLE partidas (
id_partida INT PRIMARY KEY,
id_copa INT,
id_fase INT,
id_estadio INT,
id_arbitro INT,
data_partida DATE,
FOREIGN KEY (id_copa) REFERENCES copas(id_copa),
FOREIGN KEY (id_fase) REFERENCES fases(id_fase),
FOREIGN KEY (id_estadio) REFERENCES estadios(id_estadio),
FOREIGN KEY (id_arbitro) REFERENCES arbitros(id_arbitro)
);

CREATE TABLE gols (
id_gol INT PRIMARY KEY,
id_partida INT,
id_jogador INT,
minuto_gol INT,
tipo_gol VARCHAR(30),
periodo VARCHAR(20),
FOREIGN KEY (id_partida) REFERENCES partidas(id_partida),
FOREIGN KEY (id_jogador) REFERENCES jogadores(id_jogador)
);

CREATE TABLE cartoes (
id_cartao INT PRIMARY KEY,
id_partida INT,
id_jogador INT,
tipo_cartao VARCHAR(20),
minuto_cartao INT,
motivo VARCHAR(100),
FOREIGN KEY (id_partida) REFERENCES partidas(id_partida),
FOREIGN KEY (id_jogador) REFERENCES jogadores(id_jogador)
);

---------------------------------------------------
-- INSERTS (6 POR TABELA)
---------------------------------------------------

INSERT INTO paises VALUES
(1,'Argentina','ARG','América','45000000','Espanhol'),
(2,'França','FRA','Europa','67000000','Francês'),
(3,'Brasil','BRA','América','210000000','Português'),
(4,'Marrocos','MAR','África','36000000','Árabe'),
(5,'Inglaterra','ENG','Europa','56000000','Inglês'),
(6,'Croácia','CRO','Europa','4000000','Croata');

INSERT INTO selecoes VALUES
(1,'Argentina',1,3,1901,'Albiceleste'),
(2,'França',2,2,1904,'Les Bleus'),
(3,'Brasil',3,1,1914,'Canarinho'),
(4,'Marrocos',4,11,1955,'Leões do Atlas'),
(5,'Inglaterra',5,5,1863,'Three Lions'),
(6,'Croácia',6,7,1912,'Vatreni');

INSERT INTO arbitros VALUES
(1,'Szymon Marciniak',2,41,10,'FIFA Elite'),
(2,'Antonio Mateu Lahoz',5,45,15,'FIFA'),
(3,'Alireza Faghani',1,44,12,'FIFA'),
(4,'Wilton Pereira Sampaio',3,40,11,'FIFA'),
(5,'Cesar Ramos',4,39,9,'FIFA'),
(6,'Michael Oliver',5,38,10,'FIFA Elite');

INSERT INTO fases VALUES
(1,'Fase de Grupos',1,48,'Grupos iniciais','Finalizada'),
(2,'Oitavas',2,16,'Mata-mata','Finalizada'),
(3,'Quartas',3,8,'Quartas de final','Finalizada'),
(4,'Semifinal',4,4,'Semifinais','Finalizada'),
(5,'Final',5,1,'Decisão','Finalizada'),
(6,'Disputa 3º lugar',6,1,'Terceiro lugar','Finalizada');

INSERT INTO jogadores VALUES
(1,'Messi',1,10,'Atacante','1987-06-24'),
(2,'Mbappé',2,10,'Atacante','1998-12-20'),
(3,'Neymar',3,10,'Atacante','1992-02-05'),
(4,'Modric',6,10,'Meio-campo','1985-09-09'),
(5,'Ronaldo',5,7,'Atacante','1985-02-05'),
(6,'Hakimi',4,2,'Lateral','1998-11-04');

INSERT INTO tecnicos VALUES
(1,'Scaloni',1,'Argentina','1978-05-16',5),
(2,'Deschamps',2,'França','1968-10-15',10),
(3,'Tite',3,'Brasil','1961-05-25',6),
(4,'Regragui',4,'Marrocos','1975-09-02',3),
(5,'Southgate',5,'Inglaterra','1970-09-03',7),
(6,'Dalic',6,'Croácia','1966-10-16',8);

INSERT INTO estadios VALUES
(1,'Lusail Stadium','Lusail',80000,2020,'Grama natural'),
(2,'Al Bayt','Al Khor',60000,2021,'Grama natural'),
(3,'Stadium 974','Doha',40000,2021,'Grama híbrida'),
(4,'Al Janoub','Al Wakrah',45000,2019,'Grama natural'),
(5,'Education City','Doha',45000,2020,'Grama natural'),
(6,'Ahmad Bin Ali','Al Rayyan',44000,2020,'Grama natural');

INSERT INTO copas VALUES
(1,2022,'Catar',32,'Argentina','2022-11-20'),
(2,2018,'Rússia',32,'França','2018-06-14'),
(3,2014,'Brasil',32,'Alemanha','2014-06-12'),
(4,2010,'África do Sul',32,'Espanha','2010-06-11'),
(5,2006,'Alemanha',32,'Itália','2006-06-09'),
(6,2002,'Coreia/Japão',32,'Brasil','2002-05-31');

INSERT INTO partidas VALUES
(1,1,5,1,1,'2022-12-18'),
(2,1,4,1,2,'2022-12-14'),
(3,1,3,2,3,'2022-12-10'),
(4,1,2,3,4,'2022-12-06'),
(5,1,1,4,5,'2022-11-24'),
(6,1,6,5,6,'2022-12-17');

INSERT INTO gols VALUES
(1,1,1,23,'Normal','1T'),
(2,1,2,80,'Pênalti','2T'),
(3,2,1,15,'Normal','1T'),
(4,3,3,55,'Normal','2T'),
(5,4,4,70,'Cabeça','2T'),
(6,5,5,10,'Normal','1T');

INSERT INTO cartoes VALUES
(1,1,3,'Amarelo',30,'Falta'),
(2,1,4,'Amarelo',60,'Reclamação'),
(3,2,2,'Amarelo',25,'Falta dura'),
(4,3,1,'Amarelo',40,'Simulação'),
(5,4,6,'Vermelho',75,'Falta grave'),
(6,5,5,'Amarelo',20,'Antijogo');

---------------------------------------------------
-- UPDATE (7 exemplos)
---------------------------------------------------

UPDATE jogadores SET numero_camisa = 30 WHERE id_jogador = 1;
UPDATE jogadores SET posicao = 'Meia' WHERE id_jogador = 4;
UPDATE selecoes SET ranking_fifa = 1 WHERE id_selecao = 1;
UPDATE tecnicos SET tempo_cargo = 6 WHERE id_tecnico = 3;
UPDATE estadios SET capacidade = 82000 WHERE id_estadio = 1;
UPDATE arbitros SET idade = 42 WHERE id_arbitro = 1;
UPDATE copas SET campeao = 'Argentina' WHERE id_copa = 1;

---------------------------------------------------
-- DELETE (6 exemplos)
---------------------------------------------------

DELETE FROM cartoes WHERE id_cartao = 6;
DELETE FROM gols WHERE id_gol = 6;
DELETE FROM jogadores WHERE id_jogador = 6;
DELETE FROM tecnicos WHERE id_tecnico = 6;
DELETE FROM partidas WHERE id_partida = 6;
DELETE FROM arbitros WHERE id_arbitro = 6;

---------------------------------------------------
-- SELECT COM INNER JOIN (5 exemplos)
---------------------------------------------------

SELECT j.nome, s.nome_selecao
FROM jogadores j
INNER JOIN selecoes s ON j.id_selecao = s.id_selecao;

SELECT p.nome_pais, s.nome_selecao
FROM paises p
INNER JOIN selecoes s ON p.id_pais = s.id_pais;

SELECT pa.id_partida, c.campeao
FROM partidas pa
INNER JOIN copas c ON pa.id_copa = c.id_copa;

SELECT g.id_gol, j.nome
FROM gols g
INNER JOIN jogadores j ON g.id_jogador = j.id_jogador;

SELECT c.id_cartao, j.nome
FROM cartoes c
INNER JOIN jogadores j ON c.id_jogador = j.id_jogador;