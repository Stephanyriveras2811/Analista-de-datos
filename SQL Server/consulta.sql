use practicas
go

select * from clientes
go

alter table clientes 
alter column cliente_id int not null;

alter table productos 
alter column producto_id int not null;

alter table ventas
alter column venta_id int not null;

alter table ventas 
alter column cantidad int not null;

use practicas
go

-- Preguntas de negocio (Nivel básico)
-- ¿Cuántos clientes hay en total? 
select COUNT (cliente_id) as total_clientes from clientes;
-- ¿Cuántos productos hay por categoría?
select p.categoria as 'Categoría', COUNT(*) as 'Total Productos' from productos p
join ventas v on p.producto_id=v.producto_id
group by p.categoria;
--¿Cuáles son las primeras 10 ventas registradas?
select top(10) v.fecha_venta, p.nombre_producto as Producto from ventas v
join productos p on v.producto_id=p.producto_id
order by v.fecha_venta asc;
--¿Qué ciudades tienen más clientes?
select ciudad, COUNT(*) as 'Total clientes' from clientes
group by ciudad
order by [Total clientes] desc;


-- Preguntas de negocio (Nivel intermedio)
-- ¿Cuántas ventas se realizaron en total?
select sum(v.cantidad * p.precio) as 'Cantidad total'from ventas v
join productos p on v.producto_id = p.producto_id;
-- ¿Cuántas ventas se hicieron en el mes de enero?
select COUNT(fecha_venta) as 'Ventas del mes Enero'
from ventas
where fecha_venta >= '2025-01-01'
  and fecha_venta < '2025-02-01';
select * from ventas
order by fecha_venta asc;
-- ¿Cuál es la cantidad promedio de productos por venta? (promedio de cantidad)
select avg(cantidad) as 'Promedio por cantidad total' 
from ventas;
-- ¿Cuáles son los 5 clientes que más compraron (según cantidad)?
select top(5) cliente_id, sum(cantidad) as total_comprado
from ventas
group by cliente_id
order by total_comprado desc;

-- Preguntas de negocio (Nivel avanzado)
-- ¿Cuál es el total de ventas por producto?
select sum(v.cantidad) as 'Total de ventas', p.nombre_producto as 'Nombre producto' from ventas v
join productos p
on v.producto_id = p.producto_id
group by p.nombre_producto
order by [Total de ventas] desc;
-- ¿Cuál es el total de ingresos por categoría?
select SUM(p.precio * v.cantidad) as 'Total ingresos', p.categoria
from productos p
join ventas v
on v.producto_id = p.producto_id
group by p.categoria
order by [Total ingresos];
-- ¿Cuál es el cliente que más dinero ha generado?
select top(1) c.cliente_id, c.nombre, SUM(p.precio * v.cantidad) as'Total de ingresos'
from clientes c
join ventas v
on c.cliente_id = v.cliente_id
join productos p
on v.producto_id = p.producto_id
group by c.cliente_id, c.nombre
order by [Total de ingresos] desc;
-- ¿Cómo afectan los descuentos al total de ingresos?
select
	SUM(p.precio * v.cantidad) as 'Sin descuento',
	SUM((p.precio * v.cantidad) * (1 - v.porcentaje_descuento)) as 'Con descuentos',
	SUM((p.precio * v.cantidad)-((p.precio * v.cantidad) * (1 - v.porcentaje_descuento))) as 'Diferencia'
from ventas v
join productos p
on v.producto_id = p.producto_id;



select * from ventas
select * from clientes
select * from productos