drop database tienda_db_in5bm;
create database tienda_db_in5bm;
use tienda_db_in5bm;
create table usuario(
	id_usuario int auto_increment not null  primary key,
    nombre_usuario varchar(60) not null,
    apellido_usuario varchar(60) not null,
    edad_usuario int not null
);
insert into usuario(nombre_usuario, apellido_usuario, edad_usuario)
values ("Pedro", "Sierra", "22");INSERT INTO usuario(nombre_usuario, apellido_usuario, edad_usuario)
VALUES 
('Luis', 'Hernandez', 21),
('Maria', 'Lopez', 22),
('Carlos', 'Gomez', 23),
('Ana', 'Martinez', 24),
('Jose', 'Perez', 25),
('Daniel', 'Ramirez', 26),
('Sofia', 'Castillo', 20),
('Miguel', 'Torres', 27),
('Valeria', 'Flores', 22),
('Jorge', 'Vasquez', 28),
('Camila', 'Rojas', 19),
('Andres', 'Morales', 30),
('Paula', 'Jimenez', 23),
('Diego', 'Cruz', 31),
('Fernanda', 'Reyes', 21),
('Ricardo', 'Mendoza', 29),
('Gabriela', 'Aguilar', 24),
('Fernando', 'Ortiz', 26),
('Lucia', 'Santos', 22),
('Sergio', 'Vega', 27),
('Natalia', 'Herrera', 20),
('Eduardo', 'Navarro', 32),
('Paola', 'Romero', 25),
('Victor', 'Dominguez', 28),
('Alejandra', 'Guerrero', 23);

create table categoria(
	id_categoria int auto_increment not null primary key,
    nombre_categoria varchar(60) not null,
    descripcion_categoria varchar(150)
);
INSERT INTO categoria (nombre_categoria, descripcion_categoria)
VALUES 
('Hogar', 'Productos para el hogar'),
('Deportes', 'Artículos deportivos'),
('Juguetes', 'Juguetes para niños'),
('Libros', 'Libros y lectura'),
('Salud', 'Cuidado personal y salud'),
('Belleza', 'Cosméticos y belleza'),
('Tecnología', 'Electrónicos'),
('Ropa', 'Prendas de vestir'),
('Automotriz', 'Repuestos y accesorios');
 
create table producto(
	id_producto int auto_increment not null primary key,
    nombre_producto varchar(80) not null,
    precio_producto decimal(10,2) not null,
    stock int not null,
    id_categoria int not null,
    constraint fk_producto_categoria
        foreign key (id_categoria)
        references categoria(id_categoria)
        on delete cascade
        on update cascade 
);

 
 
create table pedido(
	id_pedido int auto_increment not null primary key,
    fecha_pedido varchar(60) not null,
    total_pedido decimal(10,2) not null,
    id_usuario int not null,
    constraint fk_pedido_usuario
        foreign key (id_usuario)
        references usuario(id_usuario)
		on delete cascade
        on update cascade 
);

 
create table detalle_pedido(
	id_detalle int auto_increment not null primary key,
    cantidad int not null,
    precio_unitario decimal(10,2) not null,
    id_pedido int not null,
    id_producto int not null,
    constraint fk_detalle_pedido
        foreign key (id_pedido)
        references pedido(id_pedido)
        on delete cascade
        on update cascade,
    constraint fk_detalle_producto
        foreign key (id_producto)
        references producto(id_producto)
		on delete cascade
        on update cascade 
);
INSERT INTO detalle_pedido (cantidad, precio_unitario, id_pedido, id_producto) VALUES
(1, 10.50, 6, 9),
(2, 20.00, 7, 10),
(3, 15.75, 8, 11),
(4, 8.99, 9, 12),
(5, 12.50, 10, 13),
(1, 30.00, 11, 14),
(2, 7.25, 12, 15),
(3, 22.10, 13, 16),
(4, 5.50, 14, 17),
(5, 18.00, 15, 18),
(1, 14.50, 16, 19),
(2, 16.00, 17, 20),
(3, 19.75, 18, 21),
(4, 25.99, 19, 22),
(5, 9.50, 20, 23);
 
select * from usuario;
SELECT * FROM categoria;
select * from detalle_pedido;
SELECT * FROM pedido;
SELECT * FROM producto;
