-- Criação de Tabelas – CREATE TABLE
-- Sintaxe
-- CREATE TABLE nome_tabela (
-- coluna1 tipo,
-- coluna2 tipo,

-- Exemplo
CREATE TABLE Clientes (
id_cliente INT PRIMARY KEY,
nome VARCHAR(50),
cidade VARCHAR(30));


-- Explicação
-- • INT → número inteiro
-- • VARCHAR(50) → texto até 50 caracteres
-- • PRIMARY KEY → identifica unicamente cada registo

USE bdEncomendas;

-- Exercício Resolvido - Criar uma tabela Produtos.
CREATE TABLE Produtos (
id_produto INT PRIMARY KEY,
descricao VARCHAR(100),
preco DECIMAL(8,2));


-- Exercícios Propostos
-- Exercício 1 - Criar uma tabela Funcionarios com: id_funcionario, nome, salario
CREATE TABLE FUNCIONARIOS(
ID_Funcionario int primary key,
nome varchar(80),
salario decimal(8,2));

-- Exercício 2
-- Criar uma tabela Cursos com:id_curso, nome_curso, duracao:
create table cursos(
id_curso int primary key, 
nome_curso varchar(80),
duracao int);

-- Alteração de Tabelas – ALTER TABLE
-- Permite modificar uma tabela já existente.
-- Adicionar Colunas

ALTER TABLE Clientes
ADD email VARCHAR(100);

-- Alterar Tipo de Dados
ALTER TABLE Clientes
MODIFY COLUMN nome VARCHAR(100);


-- Remover Colunas
ALTER TABLE Clientes
DROP COLUMN email;


-- Exercício Resolvido - Adicionar a coluna telefone à tabela Clientes.
ALTER TABLE Clientes
ADD telefone VARCHAR(20);


-- Exercícios Propostos - Exercício 1 - Adicionar uma coluna idade à tabela Funcionarios.
ALTER TABLE FUNCIONARIOS 
ADD telefone VARCHAR(20);

-- Exercício 2 - Remover a coluna duração da tabela Cursos
ALTER TABLE CURSOS 
DROP COLUMN DURACAO;


-- Criação de Índices – CREATE INDEX
-- Um índice funciona como o índice de um livro.
-- Sem índice: Pesquisar linha a linha
-- Com índice: Acesso muito mais rápido
-- Sintaxe
-- CREATE INDEX idx_nome
-- ON Clientes(nome);

-- Exemplo
CREATE INDEX idx_cidade
ON Clientes(cidade);


-- Exercício Resolvido - Criar índice sobre o preço dos produtos.
CREATE INDEX idx_preco
ON Produtos(preco);


-- Exercícios Propostos
-- Exercício 1- Criar um índice sobre o nome dos funcionários.
CREATE INDEX IDX_NOME
ON FUNCIONARIOS(NOME);

-- Exercício 2 - Criar um índice sobre a descrição dos produtos.
CREATE INDEX IDX_DESCRRICA
ON PRODUTOS(DESCRICAO);

-- Eliminação de Tabelas e Índices
-- DROP TABLE -> Apaga a tabela completamente.

DROP TABLE Clientes;

-- DROP INDEX
DROP INDEX idx_cidade;

-- Exercício Resolvido - Eliminar a tabela Produtos.
DROP TABLE Produtos;


-- Exercícios Propostos
-- Exercício 1 - Eliminar a tabela Cursos.
DROP TABLE CURSOS;

-- Exercício 2 - Eliminar o índice idx_preco.
DROP INDEX IDX_PRECO
ON PRODUTOS;

-- Atualização de Dados
-- Inserção de Linhas – INSERT INTO

-- Exemplo
INSERT INTO Clientes
VALUES (19, 'Ana Paula', 'Braga', '8397463');

-- Inserção Especificando Colunas
INSERT INTO Clientes (id_cliente, nome, cidade, telefone)
VALUES(2, 'João', 'Porto', '87346826');


-- Exercício Resolvido
INSERT INTO Produtos
VALUES (1, 'Teclado', 29.99);

-- Exercícios Propostos
-- Exercício 1
-- Inserir na tabela Clientes: 14, Maria, Lisboa
insert into clientes
values(14, 'Maria', 'lisboa', '1342556');

-- Exercício 2
-- Inserir um produto chamado "Monitor" com preço 150€.
insert into produtos
values(1, 'Monitor', 150)

-- Alteração de Valores – UPDATE
-- Sintaxe
-- UPDATE tabela
-- SET coluna = valor
-- WHERE condição;

-- Exemplo - Alterar a cidade da Ana.
UPDATE Clientes
SET cidade = 'Guimarães'
WHERE id_cliente = 1;


UPDATE Clientes
SET cidade = 'Braga';

-- Exercício Resolvido
-- Aumentar o preço do teclado.
UPDATE Produtos
SET preco = 35.00
WHERE id_produto = 1;

-- Exercícios Propostos
-- Exercício 1
-- Alterar o nome do cliente João para João Silva.
update clientes
set preco = 35.00
where id_produto = 1;

-- Exercício 2
-- Alterar o preço do Monitor para 170€.
update clientes
set preco= 170
where nome='Monitor';

-- Eliminação de Linhas – DELETE FROM
-- Sintaxe
-- DELETE FROM tabela
-- WHERE condição;

-- Exemplo - Eliminar o cliente João.

DELETE FROM Clientes 
WHERE id_cliente = 14;

-- Remove todas as linhas.
DELETE FROM Clientes;

-- Exercício Resolvido
-- Eliminar o produto com id 1.
DELETE FROM Produtos
WHERE id_produto = 1;


-- Exercícios Propostos
-- Exercício 1 - Eliminar o cliente Maria
delete from clientes
where nome='Maria';

-- Exercício 2 - Eliminar todos os produtos com preço inferior a 10€.
delete from produtos
where preco<10;

-- Conceito de Transação
-- O que é uma Transação?
-- Uma transação é um conjunto de operações executadas como uma única unidade lógica.
-- Exemplo:
-- Transferência bancária
-- 1. Retirar 100€
-- 2. Depositar 100€
-- As duas operações devem acontecer juntas.
-- COMMIT
-- Confirma as alterações.
-- COMMIT;
-- ROLLBACK
-- Desfaz alterações ainda não confirmadas.
-- ROLLBACK;

-- Exemplo Completo
BEGIN TRANSACTION;
UPDATE Conta
SET saldo = saldo - 100
WHERE id = 1;
UPDATE Conta
SET saldo = saldo + 100
WHERE id = 2;
COMMIT;

-- Se houver erro: ROLLBACK;
-- Exercício Resolvido
START TRANSACTION;
UPDATE Produtos
SET preco = 50
WHERE id_produto = 1;
ROLLBACK;

-- Resultado: o preço não é alterado.
-- Exercícios Propostos
INSERT INTO FUNCIONARIOS
VALUES(1, 'ANA', 2000, 30);
INSERT INTO FUNCIONARIOS
VALUES(2, 'João', 2100, 32);
INSERT INTO FUNCIONARIOS
VALUES(3, 'MARIA', 1800,40);

-- Exercício 1 - Criar uma transação que aumente o salário de um funcionário e depois execute COMMIT.
START transaction;
UPDATE FUNCIONARIOS
SET SALARIO=SALARIO + 200
WHERE ID_FUNCIONARIOS=2;
COMMIT;


-- Exercício 2 - Criar uma transação e anulá-la com ROLLBACK.
START transaction;
UPDATE FUNCIONARIOS
SET SALARIO= 5000
WHERE ID_FUNCIONARIOS=2;
COMMIT;

-- Privilégios e Controlo de Acessos
-- Conceito
-- Nem todos os utilizadores devem ter as mesmas permissões.
-- Exemplos:
-- Utilizador Permissões
-- Administrador Tudo
-- Funcionário Ler dados
-- Estagiário Apenas consultar

-- GRANT: Concede permissões.

CREATE USER 'Casimiro ' @ 'localhost' identified by'1234';
CREATE USER 'rui ' @ 'localhost' identified by'1234';

CREATE USER 'ze ' @ '%' identified by'1234';


-- Exemplo

GRANT SELECT
ON Clientes
TO utilizador1;
Permitir leitura e inserção:
GRANT SELECT, INSERT
ON Clientes
TO utilizador1;

-- REVOKE - Remove permissões.
REVOKE INSERT
ON Clientes
FROM utilizador1;


-- Exercício Resolvido
-- Permitir consultas na tabela Produtos.
GRANT SELECT
ON Produtos
TO 'ana@localhost';

-- Exercícios Proposto - Exercício 1 - Dar permissões de SELECT e UPDATE sobre Clientes.
grant select, update
on clientes
to 'ana@localhost';


-- Exercício 2 - Retirar a permissão UPDATE de um utilizador.
revoke update
on clientees
from 'ana@localhost';