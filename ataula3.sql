create database biblioteca;

use biblioteca;

create table livros (
	id int auto_increment primary KEY,
    titulo varchar (100),
    autor varchar (55),
    ano_publicado int
);

insert into livros (id, titulo, autor, ano_publicado)
values
(1, 'dom casmurro', 'machado de assis', 1899),
(2, 'o alientista', 'machado de assis', 1882),
(3, 'a memoria postumas de bras cubas', 'machado de assis', 1881),
(4, 'capitoes de areia', 'jorge amado', 1937);

select * from livros;

select titulo, autor from livros;

select * from livros where autor = 'machado de assis';

update livros 
set ano_publicado = 1938
where titulo = 'capiteos de areia';
DELETE FROM livros WHERE id = 2;
DELETE FROM livros;
DROP TABLE livros;

create table usuarios (
	id int auto_increment primary KEY,
    nome varchar (100),
    email varchar (70),
    idade int
);

insert into usuarios (nome, email, idade)
values
('maria silva', 'maria@gmail.com', 30),
('luis pereira', 'luis@gmail.com', 32),
('ana costa', 'ana@gmail.com', 22);

select * from usuarios