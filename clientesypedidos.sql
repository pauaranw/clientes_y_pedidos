-- crear base de datos 
create database clientesYPedidos;

use clientesYPedidos;

-- Crear el siguiente modelo ERD para una base de datos de clientes y pedidos.
create table clientes (
	id_cliente int auto_increment primary key,
    nombre varchar(30) not null,
    direccion varchar(30),
    telefono int
);

create table pedidos (
	id_pedido int auto_increment primary key,
    fecha date not null,
    total int not null,
    cliente int,
    foreign key(cliente) references clientes(id_cliente)
);

-- Inserta al menos cinco nuevos clientes en la tabla «clientes».
insert into clientes (nombre, direccion, telefono) VALUES
('Ana García', 'Calle Sol 123', '987654321'),
('Bruno Díaz', 'Avenida Luna 45', '965432187'),
('Carla Soto', 'Paseo Estrella 67', '932165487'),
('David Mora', 'Carrera Nube 89', '963852741'),
('Elena Rico', 'Vía Láctea 10', '974185263');

-- Inserta al menos diez nuevos pedidos en la tabla «pedidos». 
INSERT INTO pedidos (cliente, fecha, total) VALUES
(1, '2025-10-01', 50.00), -- Ana
(2, '2025-10-02', 120.50), -- Bruno
(3, '2025-10-03', 75.25), -- Carla
(4, '2025-10-04', 30.90), -- David
(5, '2025-10-05', 250.00), -- Elena
(1, '2025-10-06', 15.00), -- Ana
(1, '2025-10-07', 90.50), -- Ana
(2, '2025-10-08', 45.00), -- Bruno
(3, '2025-10-09', 100.00), -- Carla
(5, '2025-10-10', 35.75); -- Elena

-- Proyecta todos los clientes de la tabla «clientes» y sus respectivos pedidos.
select * from clientes;
select * from pedidos;

-- Proyecta todos los pedidos realizados por un cliente específico, utilizando su ID.
select * from pedidos where cliente = 2;

-- Calcula el total de todos los pedidos para cada cliente.
select cliente, sum(total) as suma_pedidos 
from pedidos 
inner join clientes on clientes.id_cliente = pedidos.cliente 
group by pedidos.cliente;

-- Elimina un cliente específico de la tabla «clientes» y todos sus pedidos asociados de la tabla «pedidos».
delete from pedidos where cliente = 4;
delete from clientes where id_cliente = 4;

-- Proyecta los tres clientes que han realizado más pedidos, ordenados de forma descendente por el número de pedidos.
select count(cliente) as total_pedidos, cliente from pedidos group by cliente order by total_pedidos desc limit 3; 