-- Parte 1 – Criar uma Nova Tabela com Chave Estrangeira
-- Cada cliente pode ter vários contactos.
-- Exemplo: CLIENTES

use clientesencomendas;
-- Criar tabela CONTACTOS_CLIENTE

CREATE TABLE Contactos_Clientes(
idcontactos INT PRIMARY KEY,
tipocontacto VARCHAR(20),
contacto VARCHAR(50),
idcliente INT,
FOREIGN KEY (idcliente)
REFERENCES Clientes(idcliente));

-- Exercícios Propostos
-- Exercício 1
-- Criar tabela Moradas_Cliente.
-- Campos: id_morada, morada, codigo_postal, id_cliente

CREATE TABLE Moradas_clientes(
idmorada int primary key,
morada varchar(80),
codigoPostal varchar(30),
idcliente int,
foreign key (idcliente)
references clientes(idcliente));

-- Exercício 2
-- Criar tabela Historico_Cliente.
-- Campos: id_historico, descricao, data_registo, id_cliente
create table historico_cliente(
idhistorico int primary key,
descriçao  varchar(200),
dataResgisto date,
idcliente int,
foreign key (idcliente)
references clientes(idclientes));

-- Parte 2 – Inserir Dados
-- Inserir contactos
INSERT INTO Contactos_Cliente
VALUES (1,'Telefone','912345678',1);

INSERT INTO Contactos_Cliente
VALUES (2,'Email','ana@email.pt',1);

INSERT INTO Contactos_Cliente
VALUES (3,'Telefone','913333333',2);

-- Exercício Resolvido Inserir contacto para Carla.
INSERT INTO Contactos_Cliente
VALUES (4,'Email','carla@email.pt',3);

-- Parte 3 – Alterar Estrutura da Tabela
-- Adicionar coluna, Adicionar observações.
ALTER TABLE Contactos_Cliente
ADD observacoes VARCHAR(100);

-- Exercício Resolvido - Adicionar coluna principal.
ALTER TABLE Contactos_Cliente
ADD principal CHAR(1);

-- Exercícios Propostos
-- 1. Adicionar data_criacao.
alter table contactos_clientes
add data_criação date;

-- 2. Adicionar ativo.
alter table contactos_clientes
add ativo char(1);

-- 3. Adicionar origem.
alter table contactos_clientes
add origem varchar(20);

alter table contactos_clientes
add data_criação date;

-- Parte 4 – Alterar Dados (UPDATE)
-- Alterar contacto
UPDATE Contactos_Cliente
SET contacto='919999999'
WHERE idcontacto=1;

-- Exercício Resolvido
-- Alterar tipo.
UPDATE Contactos_Cliente
SET tipocontacto='Telemóvel'
WHERE idcontacto=3;

-- Exercícios Propostos
-- 1. Alterar email da Ana.
update contactos_clientes
set email="emailana@gmail.com"
where idcontactos=1;

-- 2. Alterar todos os contactos para ativo='S'.
update contactos_clientes
set ativo="S";

-- 3. Alterar observações.
update contactos_clientes
set observaçoes="Nada a registar";

-- Parte 5 – Eliminar Dados - Eliminar um contacto.
DELETE FROM Contactos_Cliente
WHERE idcontactos=2;

-- Exercício Resolvido - Eliminar contacto 4.
DELETE FROM Contactos_Cliente
WHERE idcontactos=4;

-- Exercícios Propostos
-- 1. Eliminar todos os emails.
delete from contactos_clientes
where tipocontactos="Email";

-- 2. Eliminar contactos do cliente 2.
delete from Contactos_Cliente
where idcontactos=2;

-- 3. Eliminar contactos sem observações.
delete from contactos_cliente
where observaçoes is null;

-- Parte 6 – Eliminar Campos (DROP COLUMN) - Remover observações
ALTER TABLE Contactos_Cliente
DROP COLUMN observacoes;

-- Exercício Resolvido - Eliminar principal.
ALTER TABLE Contactos_Cliente
DROP COLUMN principal;

-- Exercícios Propostos
-- 1. Eliminar ativo.
alter table contacto_cliente
drop column ativo;

-- 2. Eliminar origem.
alter table contactos_cliente
drop column origem;

-- 3. Eliminar data_criacao.
alter table contactos_clientes
drop column data_criacao;

-- Parte 7 – Transações - Confirmar alterações
start TRANSACTION;
UPDATE Contactos_Cliente
SET contacto='911111111'
WHERE idcontacto=1;

COMMIT;

-- Anular alterações
start TRANSACTION;
DELETE FROM Contactos_Cliente
WHERE idcontacto=3;
ROLLBACK;

-- Exercício Resolvido
start TRANSACTION;
INSERT INTO Contactos_Cliente
VALUES (7,'Telefone','914444444',1,"2026-01-01");
ROLLBACK;
-- Resultado: o registo não fica gravado.

-- Exercícios Propostos
-- 1. Inserir contacto e confirmar.
start TRANSACTION;
INSERT INTO Contactos_Cliente
VALUES (6,'Telefone','222222222',1,"2026-02-02");
COMMIT;

-- 2. Atualizar contacto e anular.
start transaction;
update contactos_clientes
set cntactos="444444444"
where idcontactos=9;
rollback;

-- 3. Inserir dois contactos numa transação.
start TRANSACTION;
INSERT INTO Contactos_Cliente
VALUES (2,'Telefone','234464894683',1,"2026-03-03");
COMMIT;
start TRANSACTION;
INSERT INTO Contactos_Cliente
VALUES (3,'Telefone','467654886764',1,"2026-03-03");
COMMIT;

-- Parte 8 – Permissões - Dar permissões

create user 'maria'@'localhost' identified by '1234';
create user 'manel'@'localhost' identified by '1234';
create user 'op'@'localhost' identified by '1234';

grant select, insert on clientesencomendas.*
to 'joana'@'localhost';

grant select, insert, update, delete on clientesencomendas.*
to 'joana'@'localhost';

grant select, insert, update, delete on clientesencomendas.*
to 'manel'@'localhost';

-- Retirar permissões
-- REVOKE INSERT

revoke update, delete on clientesencomendas.*
from 'joana'@'localhost';

-- Exercícios Propostos
-- 1. Dar SELECT sobre CLIENTES.
grant select on clientesencomendas.clientes
to 'op'@'localhost';

-- 2. Dar INSERT sobre CONTACTOS_CLIENTE.
grant insert, update on clientesencomendas.contactos_clientes
to 'op'@'localhost';

-- 3. Retirar UPDATE.
revoke insert, update on clientesencomendas.contactos_clientes
from 'op'@'localhost';

-- 4. Retirar todas as permissões.
revoke update on clientesencomendas.contactos_clientes
from 'op'@'localhosp';

-- Parte 9 – Eliminar Tabela - Apagar tabela
DROP TABLE historico_Cliente;

-- Exercícios Propostos
-- 1. Eliminar Moradas_Cliente.
drop table morada_clientes;

select *
from information_schema.user_privileges; 