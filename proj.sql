create database SGE;

use SGE;

create table aluno (
	id_aluno int auto_increment primary key,
	nome varchar (100),
	dat_nasc date
);

insert into cursos (id_curso, nome_curso, preco)
values
(1, "'engenharia de computacao", 3518.10),
(2, "analise desenvolvimento de sistenas", 2758),
(3, "ciencia da computacao", 1800);

insert into aluno(id_aluno, nome, dat_nasc)
values
(1, 'Ana Pereira', '2002-04-10'),
(2, 'Bruno Costa', '2001-09-23'),
(3, 'Carla Mendes', '2000-12-05');

alter table aluno
ADD column email varchar (50);

alter table aluno
add column id_curso int;

alter table aluno
ADD constraint fk_aluno_curso
foreign key (id_curso) references cursos (id_curso);

alter table cursos
add column preco DECIMAL (10,2);

create table cursos (
	id_curso int auto_increment primary key,
    nome_curso varchar (75),
    carga_horaria int,
    disciplinas varchar (75),
    horarios datetime
);

create table professores(
	id_professores int auto_increment primary key,
    nome_professores varchar (75),
    materia_daula varchar (75),
    dat_nasc date
);

insert into professores (id_professores, nome_professores, dat_nasc)
values
(1, 'Paulo Henrique', '1989-06-51'),
(2, 'Luciana Rocha', '1975-11-21'), 
(3, 'Marcos Almeida', '1988-03-27');

create table adm (
	id_adm int auto_increment primary key,
    grade_horario int,
    materia_aluno varchar (75),
    notas int
);

insert into adm (id_adm, materia_aluno, notas)
values
(1, 1001, 8.5),
(2, 1002, 7.8),
(3, 1003, 9.2);