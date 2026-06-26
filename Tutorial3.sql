CREATE DATABASE escola;
USE escola;
 
CREATE TABLE Alunos(
    id_aluno INT PRIMARY KEY,
    nome VARCHAR(50),
    curso VARCHAR(20),
    idade INT
);
 
CREATE TABLE Disciplinas(
    id_disc INT PRIMARY KEY,
    disciplina VARCHAR(50),
    horas INT
);
 
INSERT INTO Alunos VALUES (1, 'Ana',    'PSI',  17);
INSERT INTO Alunos VALUES (2, 'Bruno',  'GPSI', 18);
INSERT INTO Alunos VALUES (3, 'Carla',  'PSI',  16);
 
INSERT INTO Disciplinas VALUES (1, 'Programação',  150);
INSERT INTO Disciplinas VALUES (2, 'Bases de Dados', 100);
 
 
-- CREATE TABLE Alunos (
-- id_aluno INT PRIMARY KEY,
-- nome VARCHAR(50),
-- curso VARCHAR(20),
-- idade INT);
 
-- Exercício Resolvido 1 – Criar tabela Professores
CREATE TABLE Professores (
    id_professor  INT PRIMARY KEY,
    nome VARCHAR(50),
    especialidade VARCHAR(50)
);
 
-- Exercício Resolvido 2 – Criar tabela Salas
CREATE TABLE Salas (
    id_sala INT PRIMARY KEY,
    capacidade INT
);
 
-- Exercícios Propostos
-- 1. Criar tabela Livros
CREATE TABLE Livros (
    id_livro INT PRIMARY KEY,
    titulo VARCHAR(100),
    autor VARCHAR(50),
    ano INT
);
 
-- 2. Criar tabela Clientes
CREATE TABLE Clientes (
    id_cliente INT PRIMARY KEY,
    nome VARCHAR(50),
    email VARCHAR(100)
);
 
-- 3. Criar tabela Produtos
CREATE TABLE Produtos (
    id_produto INT PRIMARY KEY,
    nome VARCHAR(50),
    preco DECIMAL(10,2)
);
 
-- 4. Criar tabela Encomendas
CREATE TABLE Encomendas (
    id_encomenda INT PRIMARY KEY, data DATE,
    valor DECIMAL(10,2)
);
 
-- 5. Criar tabela Funcionarios
CREATE TABLE Funcionarios (
    id INT PRIMARY KEY,
    nome VARCHAR(50),
    salario DECIMAL(10,2),
    departamento VARCHAR(50)
);
 
 
 
-- Adicionar email
ALTER TABLE Alunos
ADD email VARCHAR(100);
 
-- Exercício Resolvido – Adicionar telefone
ALTER TABLE Alunos
ADD telefone VARCHAR(20);
 
-- Exercício Resolvido – Adicionar morada
ALTER TABLE Alunos
ADD morada VARCHAR(100);
 
-- 1. Adicionar data_nascimento
ALTER TABLE Alunos
ADD data_nascimento DATE;
 
-- 2. Adicionar genero
ALTER TABLE Alunos
ADD genero VARCHAR(10);
 
-- 3. Adicionar codigo_postal
ALTER TABLE Alunos
ADD codigo_postal VARCHAR(10);
 
-- 4. Remover coluna morada
ALTER TABLE Alunos
DROP COLUMN morada;
 
-- 5. Remover coluna telefone
ALTER TABLE Alunos
DROP COLUMN telefone;
 
 
 
-- Exemplo
CREATE INDEX idx_nome
ON Alunos(nome);
 
-- Exercício Resolvido
CREATE INDEX idx_curso
ON Alunos(curso);
 
-- Exercício Resolvido
CREATE INDEX idx_idade
ON Alunos(idade);
 
 -- 1. Índice para email
CREATE INDEX idx_email
ON Alunos(email);
 
-- 2. Índice para disciplina
CREATE INDEX idx_disciplina
ON Disciplinas(disciplina);
 
-- 3. Índice para especialidade
CREATE INDEX idx_especialidade
ON Professores(especialidade);
 
-- 4. Índice para capacidade
CREATE INDEX idx_capacidade
ON Salas(capacidade);
 

 
-- Exemplo
DROP TABLE IF EXISTS Salas;
 
DROP INDEX idx_nome ON Alunos;
 
-- Exercício Resolvido
DROP TABLE IF EXISTS Professores;
 
-- 1. Eliminar tabela Livros
DROP TABLE IF EXISTS Livros;
 
-- 2. Eliminar tabela Produtos
DROP TABLE IF EXISTS Produtos;
 
-- 3. Eliminar índice idx_curso
DROP INDEX idx_curso ON Alunos;
 
-- 4. Eliminar índice idx_idade
DROP INDEX idx_idade ON Alunos;
 
 
 INSERT INTO Alunos (id_aluno, nome, curso, idade) VALUES (4, 'Daniel', 'GPSI', 17);
 
-- Exercício Resolvido
INSERT INTO Alunos (id_aluno, nome, curso, idade) VALUES (5, 'Eva', 'PSI', 18);
 
-- Exercício Resolvido
INSERT INTO Disciplinas (id_disc, disciplina, horas) VALUES (3, 'Redes', 120);
 
-- Exercícios Propostos – Alunos
INSERT INTO Alunos (id_aluno, nome, curso, idade) VALUES (6, 'Filipe', 'PSI',  17);
INSERT INTO Alunos (id_aluno, nome, curso, idade) VALUES (7, 'Gabriela', 'GPSI', 18);
INSERT INTO Alunos (id_aluno, nome, curso, idade) VALUES (8, 'Hugo', 'PSI',  16);
 
-- Exercícios Propostos – Disciplinas
INSERT INTO Disciplinas (id_disc, disciplina, horas) VALUES (4, 'Sistemas Operativos', 100);
INSERT INTO Disciplinas (id_disc, disciplina, horas) VALUES (5, 'Matemática', 90);
 
-- Exemplo
UPDATE Alunos
SET idade = 18
WHERE id_aluno = 1;
 
-- Exercício Resolvido
UPDATE Alunos
SET curso = 'Informática'
WHERE id_aluno = 2;
 
-- Exercício Resolvido
UPDATE Disciplinas
SET horas = 120
WHERE id_disc = 2;
 
-- Exercícios Propostos - 1. Alterar idade da Carla para 17
UPDATE Alunos
SET idade = 17
WHERE nome = 'Carla';
 
-- 2. Alterar curso da Ana para GPSI
UPDATE Alunos
SET curso = 'GPSI'
WHERE nome = 'Ana';
 
-- 3. Alterar horas de Programação para 180
UPDATE Disciplinas
SET horas = 180
WHERE disciplina = 'Programação';
 
-- 4. Alterar todas as disciplinas para 90 horas
UPDATE Disciplinas
SET horas = 90;
 
-- Exercício Desafio – Aumentar em 10 horas todas as disciplinas
UPDATE Disciplinas
SET horas = horas + 10;
 
 
-- Exemplo
DELETE FROM Alunos
WHERE id_aluno = 3;
 
-- Exercício Resolvido
DELETE FROM Disciplinas
WHERE id_disc = 2;
 
-- Exercício Resolvido
DELETE FROM Alunos
WHERE idade < 17;
 
-- Exercícios Propostos - 1. Eliminar Bruno
DELETE FROM Alunos
WHERE nome = 'Bruno';
 
-- 2. Eliminar todos os alunos de PSI
DELETE FROM Alunos
WHERE curso = 'PSI';
 
-- 3. Eliminar disciplinas com menos de 100 horas
DELETE FROM Disciplinas
WHERE horas < 100;
 

DELETE FROM Salas;
 
 
 
-- Exemplo
START TRANSACTION;
UPDATE Alunos
SET idade = 20
WHERE id_aluno = 1;
COMMIT;
 
-- Exercício Resolvido – DELETE com ROLLBACK (o aluno continua na tabela)
START TRANSACTION;
DELETE FROM Alunos
WHERE id_aluno = 2;
ROLLBACK;
 
-- Exercício Resolvido – INSERT com COMMIT
START TRANSACTION;
INSERT INTO Alunos (id_aluno, nome, curso, idade) VALUES (9, 'Inês', 'PSI', 17); 
COMMIT;
 
-- Exercício 1 – Inserir um aluno e confirmar
START TRANSACTION;
INSERT INTO Alunos (id_aluno, nome, curso, idade) VALUES (10, 'João', 'GPSI', 17);
COMMIT;
 
-- Exercício 2 – Eliminar uma disciplina e anular
START TRANSACTION;
DELETE FROM Disciplinas
WHERE id_disc = 1;
ROLLBACK;
 
-- Exercício 3 – Alterar uma idade e executar ROLLBACK
START TRANSACTION;
UPDATE Alunos
SET idade = 25
WHERE id_aluno = 9;
ROLLBACK;
 
-- Exercício 4 – Inserir dois alunos na mesma transação
START TRANSACTION;
INSERT INTO Alunos (id_aluno, nome, curso, idade)
VALUES (11, 'Luísa', 'PSI', 18);
INSERT INTO Alunos (id_aluno, nome, curso, idade)
VALUES (12, 'Miguel', 'GPSI', 17);
COMMIT;
 
 
 
-- Criar utilizadores de teste (se não existirem)
CREATE USER  'professor1'@'localhost'   IDENTIFIED BY 'pass123';
CREATE USER  'secretaria'@'localhost'   IDENTIFIED BY 'pass123';
CREATE USER  'utilizador_aluno'@'localhost' IDENTIFIED BY 'pass123';
CREATE USER  'biblioteca'@'localhost'   IDENTIFIED BY 'pass123';
 
-- Exemplo
GRANT SELECT
ON escola.Alunos
TO 'professor1'@'localhost';
 
-- Exercício Resolvido – Dar INSERT a secretaria
GRANT INSERT
ON escola.Alunos
TO 'secretaria'@'localhost';
 
-- Exercício Resolvido – Retirar INSERT a secretaria
REVOKE INSERT
ON escola.Alunos
FROM 'secretaria'@'localhost';
 
-- Exercício 1 – Dar SELECT a utilizador_aluno
GRANT SELECT
ON escola.Alunos
TO 'utilizador_aluno'@'localhost';
 
-- Exercício 2 – Dar SELECT, INSERT, UPDATE a secretaria
GRANT SELECT, INSERT, UPDATE
ON escola.Alunos
TO 'secretaria'@'localhost';
 
-- Exercício 3 – Retirar UPDATE a secretaria
REVOKE UPDATE
ON escola.Alunos
FROM 'secretaria'@'localhost';
 
-- Exercício 4 – Retirar todas as permissões a secretaria
REVOKE ALL PRIVILEGES
ON escola.Alunos
FROM 'secretaria'@'localhost';
 
 
-- 1. Criar tabela Cursos
CREATE TABLE IF NOT EXISTS Cursos (
    id_curso INT  PRIMARY KEY,
    nome VARCHAR(50),
    duracao INT
);
 
-- 2. Inserir 3 cursos
INSERT INTO Cursos (id_curso, nome, duracao) VALUES (1, 'PSI', 3);
INSERT INTO Cursos (id_curso, nome, duracao) VALUES (2, 'GPSI', 3);
INSERT INTO Cursos (id_curso, nome, duracao) VALUES (3, 'TIC', 2);
 
-- 3. Adicionar coluna coordenador
ALTER TABLE Cursos
ADD coordenador VARCHAR(50);
 
-- 4. Atualizar o coordenador de um curso
UPDATE Cursos
SET coordenador = 'Prof. Silva'
WHERE id_curso = 1;
 
-- 5. Eliminar um curso
DELETE FROM Cursos
WHERE id_curso = 3;
 
-- 6. Criar índice sobre nome do curso
CREATE INDEX idx_nome_curso
ON Cursos(nome);
 

 
-- 2. Inserir 5 funcionários
INSERT INTO Funcionarios (id, nome, salario, departamento) VALUES (1, 'Ana', 1200.00, 'RH');
INSERT INTO Funcionarios (id, nome, salario, departamento) VALUES (2, 'Bruno', 850.00, 'TI');
INSERT INTO Funcionarios (id, nome, salario, departamento) VALUES (3, 'Carla', 1500.00, 'Financeiro');
INSERT INTO Funcionarios (id, nome, salario, departamento) VALUES (4, 'Daniel', 780.00, 'TI');
INSERT INTO Funcionarios (id, nome, salario, departamento) VALUES (5, 'Eva', 1100.00, 'RH');
 
-- 3. Alterar salários (aumento de 10% a todos)
UPDATE Funcionarios
SET salario = salario * 1.10;
 
-- 4. Eliminar funcionários com salário inferior a 900€
DELETE FROM Funcionarios
WHERE salario < 900;
 
-- 5. Criar índice sobre departamento
CREATE INDEX idx_departamento
ON Funcionarios(departamento);
 
-- 6. Eliminar o índice criado
DROP INDEX idx_departamento ON Funcionarios;
 

-- 1. Criar tabela Livros
CREATE TABLE IF NOT EXISTS Livros (
    id_livro INT PRIMARY KEY,
    titulo VARCHAR(100),
    autor VARCHAR(50),
    ano INT
);
 
-- 2. Inserir 5 livros
INSERT INTO Livros (id_livro, titulo, autor, ano) VALUES (1, 'Os Lusíadas', 'Luís de Camões', 1572);
INSERT INTO Livros (id_livro, titulo, autor, ano) VALUES (2, 'Mensagem', 'Fernando Pessoa', 1934);
INSERT INTO Livros (id_livro, titulo, autor, ano) VALUES (3, 'O Crime do Padre Amaro', 'Eça de Queirós', 1875);
INSERT INTO Livros (id_livro, titulo, autor, ano) VALUES (4, 'Saramago: Ensaio', 'José Saramago', 1982);
INSERT INTO Livros (id_livro, titulo, autor, ano) VALUES (5, 'A Selva', 'Ferreira de Castro', 1930);
 
-- 3. Adicionar coluna editora
ALTER TABLE Livros
ADD editora VARCHAR(50);
 
-- 4. Atualizar duas editoras
UPDATE Livros
SET editora = 'Porto Editora'
WHERE id_livro = 1;
 
UPDATE Livros
SET editora = 'Ática'
WHERE id_livro = 2;
 
-- 5. Criar índice sobre título
CREATE INDEX idx_titulo
ON Livros(titulo);
 
-- 6. Eliminar um livro
DELETE FROM Livros
WHERE id_livro = 5;
 
-- 7. Transação completa
START TRANSACTION;
INSERT INTO Livros (id_livro, titulo, autor, ano, editora) VALUES (6, 'Memorial do Convento', 'José Saramago', 1982, 'Caminho');
UPDATE Livros
SET autor = 'J. Saramago'
WHERE id_livro = 6;
COMMIT;
 
-- 8. Dar permissão SELECT ao utilizador biblioteca
GRANT SELECT
ON escola.Livros
TO 'biblioteca'@'localhost';
 
-- 9. Retirar essa permissão
REVOKE SELECT
ON escola.Livros
FROM 'biblioteca'@'localhost';