 -- drop database sg_eventos;

create database if not exists sg_eventos;
use sg_eventos;

create table usuarios (
	id int auto_increment,
    nome varchar(100) not null, 
    email varchar(100) not null unique, 
    senha varchar(128) not null, 
    perfil varchar(20) not null default 'Organiador',
    primary key (id)
);

create table categorias (
	id int auto_increment,
    nome varchar(60) not null unique, 
    descricao varchar(300),
    primary key (id)
);

create table eventos (
	id int auto_increment,
    titulo varchar(200) not null, 
    descricao text,
    data_evento date not null, 
    horario time not null, 
    local_evento varchar(200) not null, 
    vagas int not null, 
    categoria_id int not null, 
    usuario_id int not null, 
    primary key (id), 
    foreign key (categoria_id) references categorias(id),
    foreign key (usuario_id) references usuarios(id)
);

create table participantes (
	id int auto_increment, 
    nome varchar(100) not null, 
    cpf varchar(14) not null unique, 
    email varchar(100) not null, 
    telefone varchar(15), 
    evento_id int not null, 
    primary key (id),
    foreign key (evento_id) references eventos(id)
);

insert into usuarios (nome, email, senha, perfil) values ('Administrador', 'admin@eventos.com', '7fcf4ba391c48784edde599889d6e3f1e47a27db36ecc050cc92f259bfac38afad2c68a1ae804d77075e8fb722503f3eca2b2c1006ee6f6c7b7628cb45fffd1d', 'ADMIN');