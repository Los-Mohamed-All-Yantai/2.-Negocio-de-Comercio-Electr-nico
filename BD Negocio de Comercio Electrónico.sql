-- Caso 2: Negocio de Comercio Electrónico
-- [Tu Nombre]

use master
go

if DB_ID('BD_Ecommerce') is not null
    drop database BD_Ecommerce
go
create database BD_Ecommerce
go
use BD_Ecommerce
go

-- ======================================================
-- 1. TABLAS MAESTRAS
-- ======================================================

if OBJECT_ID('TCategoria') is not null drop table TCategoria
go
create table TCategoria
(
    IdCategoria int primary key identity(1,1),
    Nombre varchar(100) not null,
    Descripcion varchar(255) not null
)
go

if OBJECT_ID('TMarca') is not null drop table TMarca
go
create table TMarca
(
    IdMarca int primary key identity(1,1),
    Nombre varchar(100) not null,
    PaisOrigen varchar(100) not null
)
go

if OBJECT_ID('TProducto') is not null drop table TProducto
go
create table TProducto
(
    IdProducto int primary key identity(1,1),
    Nombre varchar(100) not null,
    Descripcion varchar(255) not null,
    Precio decimal(10,2) not null,
    StockDisponible int not null,
    IdMarca int,
    IdCategoria int,
    constraint FK_Marca_Prod foreign key(IdMarca) references TMarca(IdMarca),
    constraint FK_Cat_Prod foreign key(IdCategoria) references TCategoria(IdCategoria)
)
go

if OBJECT_ID('TCliente') is not null drop table TCliente
go
create table TCliente
(
    IdCliente int primary key identity(1,1),
    NombreCompleto varchar(100) not null,
    Email varchar(100) unique not null,
    Password varchar(100) not null
)
go

if OBJECT_ID('TDireccionEnvio') is not null drop table TDireccionEnvio
go
create table TDireccionEnvio
(
    IdDireccion int primary key identity(1,1),
    DireccionDetallada varchar(255) not null,
    IdCliente int,
    constraint FK_Cli_Dir foreign key(IdCliente) references TCliente(IdCliente)
)
go

if OBJECT_ID('TPedido') is not null drop table TPedido
go
create table TPedido
(
    IdPedido int primary key identity(1,1),
    Fecha datetime not null,
    Estado varchar(50) not null check (Estado in ('Pendiente', 'Enviado', 'Entregado')),
    IdCliente int,
    constraint FK_Cli_Ped foreign key(IdCliente) references TCliente(IdCliente)
)
go

if OBJECT_ID('TItemPedido') is not null drop table TItemPedido
go
create table TItemPedido
(
    IdItem int primary key identity(1,1),
    Cantidad int not null,
    IdPedido int,
    IdProducto int,
    constraint FK_Ped_Item foreign key(IdPedido) references TPedido(IdPedido),
    constraint FK_Prod_Item foreign key(IdProducto) references TProducto(IdProducto)
)
go

if OBJECT_ID('TOpinion') is not null drop table TOpinion
go
create table TOpinion
(
    IdOpinion int primary key identity(1,1),
    Calificacion int not null check (Calificacion between 1 and 5),
    Comentario varchar(255) not null,
    Fecha datetime not null,
    IdItem int,
    constraint FK_Item_Op foreign key(IdItem) references TItemPedido(IdItem)
)
go

-- ======================================================
-- 2. INGRESO DE DATOS (Formato solicitado)
-- ======================================================

insert into TCategoria values('Telefonos','Smartphones y mas')
insert into TCategoria values('Laptops','Equipos portatiles')
insert into TCategoria values('Audio','Equipos de sonido')
insert into TCategoria values('Camaras','Foto y video')
insert into TCategoria values('Tabletas','Dispositivos tactiles')
insert into TCategoria values('Consolas','Videojuegos')
insert into TCategoria values('Redes','Equipos de red')
insert into TCategoria values('Discos','Almacenamiento')
insert into TCategoria values('Relojes','Smartwatches')
insert into TCategoria values('Mouse','Perifericos')
select * from TCategoria

insert into TMarca values('Apple','EE. UU.')
insert into TMarca values('Samsung','Corea')
insert into TMarca values('Sony','Japon')
insert into TMarca values('Dell','EE. UU.')
insert into TMarca values('Xiaomi','China')
insert into TMarca values('HP','EE. UU.')
insert into TMarca values('Asus','Taiwan')
insert into TMarca values('Logitech','Suiza')
insert into TMarca values('Intel','EE. UU.')
insert into TMarca values('Bose','EE. UU.')
select * from TMarca

insert into TProducto values('iPhone 15','Gama alta 128GB',1000,50,1,1)
insert into TProducto values('Galaxy S24','Pantalla AMOLED',900,40,2,1)
insert into TProducto values('XPS 15','Procesador i7',1500,10,4,2)
insert into TProducto values('WH-1000XM5','Cancelacion ruido',350,25,3,3)
insert into TProducto values('iPad Pro','M2 Chip',1100,15,1,5)
insert into TProducto values('PS5','Consola 4K',500,20,3,6)
insert into TProducto values('Redmi 13','Gama media',250,100,5,1)
insert into TProducto values('G502','Mouse Gaming',80,50,8,10)
insert into TProducto values('QuietComfort','Audifonos Bose',400,12,10,3)
insert into TProducto values('Zenbook','OLED Screen',1300,8,7,2)
select * from TProducto

insert into TCliente values('Juan Perez','juan@mail.com','clv1')
insert into TCliente values('Maria Jara','maria@mail.com','clv2')
insert into TCliente values('Carlos Solis','carlos@mail.com','clv3')
insert into TCliente values('Ana Ruiz','ana@mail.com','clv4')
insert into TCliente values('Luis Vera','luis@mail.com','clv5')
insert into TCliente values('Elena Paz','elena@mail.com','clv6')
insert into TCliente values('Roberto Meza','rober@mail.com','clv7')
insert into TCliente values('Sofia Gil','sofia@mail.com','clv8')
insert into TCliente values('Diego Leon','diego@mail.com','clv9')
insert into TCliente values('Carla Reas','carla@mail.com','clv10')
select * from TCliente

insert into TDireccionEnvio values('Calle A 123',1)
insert into TDireccionEnvio values('Oficina 402',1)
insert into TDireccionEnvio values('Av. Sol 456',2)
insert into TDireccionEnvio values('Jr. Ica 789',3)
insert into TDireccionEnvio values('Calle Mar 101',4)
insert into TDireccionEnvio values('Av. Lima 202',5)
insert into TDireccionEnvio values('Urb. Paz 303',6)
insert into TDireccionEnvio values('Pje. Luz 404',7)
insert into TDireccionEnvio values('Av. Grau 505',8)
insert into TDireccionEnvio values('Calle Real 606',9)
select * from TDireccionEnvio

insert into TPedido values('2026-03-01 10:00','Entregado',1)
insert into TPedido values('2026-03-01 11:00','Enviado',2)
insert into TPedido values('2026-03-02 09:00','Pendiente',3)
insert into TPedido values('2026-03-03 14:00','Entregado',4)
insert into TPedido values('2026-03-04 16:00','Enviado',5)
insert into TPedido values('2026-03-05 08:00','Pendiente',6)
insert into TPedido values('2026-03-06 12:00','Entregado',7)
insert into TPedido values('2026-03-07 15:00','Enviado',8)
insert into TPedido values('2026-03-08 10:00','Pendiente',9)
insert into TPedido values('2026-03-09 17:00','Entregado',10)
select * from TPedido

insert into TItemPedido values(1,1,1)
insert into TItemPedido values(2,2,2)
insert into TItemPedido values(1,3,3)
insert into TItemPedido values(3,4,8)
insert into TItemPedido values(1,5,4)
insert into TItemPedido values(1,6,7)
insert into TItemPedido values(1,7,6)
insert into TItemPedido values(2,8,2)
insert into TItemPedido values(1,9,3)
insert into TItemPedido values(1,10,1)
select * from TItemPedido

insert into TOpinion values(5,'Excelente calidad','2026-03-10',1)
insert into TOpinion values(4,'Muy rapido','2026-03-11',2)
insert into TOpinion values(5,'Lo mejor','2026-03-11',3)
insert into TOpinion values(3,'Caja dañada','2026-03-12',4)
insert into TOpinion values(5,'Audio top','2026-03-12',5)
insert into TOpinion values(4,'Cumple','2026-03-13',6)
insert into TOpinion values(2,'No me gusto','2026-03-13',7)
insert into TOpinion values(5,'Recomendado','2026-03-14',8)
insert into TOpinion values(4,'Buena compra','2026-03-14',9)
insert into TOpinion values(5,'Genial','2026-03-15',10)
select * from TOpinion