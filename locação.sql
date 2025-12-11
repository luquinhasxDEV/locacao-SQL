create database LojaLocacao;

use LojaLocacao;

create table loja(
	cod_loja smallint(6) not null auto_increment,
    nome_loja varchar(40) not null,
    endereco varchar(40) not null,
    bairro varchar(40) not null,
    municipio varchar(40) not null,
    uf char(2) not null,
    primary key(cod_loja)
);

create table cliente(
	cod_cliente smallint(6) not null auto_increment,
    cod_loja smallint(6) not null,
    nome varchar(40) not null,
    fone char(10) not null,
    constraint FK_LOJA_CLIENTE foreign key(cod_loja) references loja(cod_loja),
    primary key(cod_cliente)
);

create table tipomidia(
	cod_tipomidia char(3) not null,
    descricao varchar(40) not null,
    primary key(cod_tipomidia)
);

create table categoria(
	cod_categoria char(2) not null,
    descricao varchar(40) not null,
    primary key(cod_categoria)
);

create table titulo(
	cod_titulo int(11) not null auto_increment,
    cod_categoria char(2) not null,
    nome_titulo varchar(150) not null,
    ano_producao decimal(4,0),
    constraint FK_CATEGORIA_TITULO foreign key(cod_categoria) references categoria(cod_categoria),
    primary key(cod_titulo)
);

create table copias(
	cod_copia smallint(6) not null auto_increment,
    cod_tipomidia char(2) not null,
    cod_titulo int(11) not null,
    status char(1) not null,
    constraint FK_TIPOMIDIA_COPIAS foreign key(cod_tipomidia) references tipomidia(cod_tipomidia),
    constraint FK_TITULO_COPIAS foreign key(cod_titulo) references titulo(cod_titulo),
    primary key(cod_copia)
);

create table locacao(
	cod_locacao int(11) not null auto_increment,
    cod_cliente smallint(6) not null,
    cod_copia smallint(6) not null,
    data_locacao date not null,
    vlr_locacao decimal(8,2),
    constraint FK_CLIENTE_LOCACAO foreign key(cod_cliente) references cliente(cod_cliente),
    constraint FK_COPIA_LOCACAO foreign key(cod_copia) references copias(cod_copia),
    primary key(cod_locacao)
);

create table venda(
	cod_venda smallint(6) not null auto_increment,
    cod_copia smallint(6) not null,
    cod_cliente smallint(6) not null,
    data_venda date not null,
    vlr_venda decimal(8,2),
    constraint FK_COPIA_VENDA foreign key(cod_copia) references copias(cod_copia),
    constraint FK_CLIENTE_VENDA foreign key(cod_cliente) references cliente(cod_cliente),
    primary key(cod_venda)
);

select locacao.data_locacao, locacao.vlr_locacao, copias.status, cliente.nome, cliente.fone, venda.data_venda, venda.vlr_venda, 
tipomidia.descricao, titulo.nome_titulo, titulo.ano_producao, categoria.descricao, loja.nome_loja, loja.bairro, loja.municipio
from locacao
inner join copias on locacao.cod_copia = copias.cod_copia
inner join cliente on locacao.cod_cliente = cliente.cod_cliente
inner join venda on cliente.cod_cliente = venda.cod_venda
inner join tipomidia on copias.cod_tipomidia = tipomidia.cod_tipomidia
inner join titulo on copias.cod_titulo = titulo.cod_titulo
inner join categoria on titulo.cod_categoria = categoria.cod_categoria
inner join loja on cliente.cod_loja = loja.cod_loja;