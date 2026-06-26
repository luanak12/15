create database bdEncomendas;
use bdEncomendas;

create table Clientes(
	IDCliente int primary key,
    nome varchar(80),
    cidade varchar(60));
    
insert into Clientes(IDCliente, nome,cidade) values ("1", "Ana", 'Braga');
insert into Clientes(IDCliente, nome,cidade) values ("2", "João", 'Porto');
insert into Clientes(IDCliente, nome,cidade) values ("3", "Marta", 'Lisboa');

CREATE TABLE ENCOMENDAS (
    IDENCOMENDAS int PRIMARY KEY,
    IDClientes int,
    dataencomenda date,
    valor decimal,
    foreign key(IDCliente) references clientes(IDCliente));
    
insert into encomendas(IDEncomendas, IDClientes, dataencomenda, valor) values ("")