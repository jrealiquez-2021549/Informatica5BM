-- Drop database if exists DB_SuperMercado;
create database DB_SuperMercado;
use DB_SuperMercado;

create table Productos (
    codigoProducto int auto_increment,
    nombreProducto varchar(100),
    descripcionProducto varchar(200),
    precioProducto decimal(10, 2),
    stockProducto int,
    primary key PK_codigoProducto (codigoProducto)
);

create table Proveedores (
    codigoProveedor int auto_increment,
    nombreProveedor varchar(100),
    contactoProveedor varchar(50),
    telefonoProveedor varchar(9),
    emailProveedor varchar(100),
    primary key PK_codigoProveedor (codigoProveedor)
);

-- PROCEDIMIENTOS ALMACENADOS (PRODUCTOS) -------------------------
-- AGREGAR PRODUCTO
Delimiter $$
create procedure sp_AgregarProducto (
    in nombre varchar(100),
    in descripcion varchar(200),
    in precio decimal(10, 2),
    in stock int)
begin
    insert into Productos (nombreProducto, descripcionProducto, precioProducto, stockProducto)
    values (nombre, descripcion, precio, stock);
end$$
Delimiter ;
call sp_AgregarProducto('Leche Entera', 'Leche de vaca fresca y pasteurizada, 1 litro', 25.50, 150);
call sp_AgregarProducto('Pan de Molde Integral', 'Pan de molde 100% integral, 500 gramos', 18.75, 80);
call sp_AgregarProducto('Huevos', 'Cartón de 12 huevos grandes', 30.00, 200);
call sp_AgregarProducto('Arroz Blanco', 'Arroz de grano largo, bolsa de 5 libras', 45.25, 120);
call sp_AgregarProducto('Aceite Vegetal', 'Aceite de cocina, 1 galón', 85.00, 60);
call sp_AgregarProducto('Tomates', 'Tomates frescos, 1 libra', 10.50, 90);
call sp_AgregarProducto('Queso Mozzarella', 'Queso para rallar, 1 libra', 65.99, 45);
call sp_AgregarProducto('Gaseosa de Cola', 'Bebida carbonatada, 2 litros', 15.00, 180);
call sp_AgregarProducto('Jabón de Baño', 'Jabón con aroma a lavanda', 8.25, 250);
call sp_AgregarProducto('Papel Higiénico', 'Paquete de 4 rollos', 22.00, 100);

-- LISTAR PRODUCTOS
Delimiter $$
create procedure sp_ListarProductos ()
begin
    select * from Productos;
end$$
Delimiter ;
call sp_ListarProductos();

-- ELIMINAR PRODUCTO
Delimiter $$
create procedure sp_EliminarProducto (
    in codProducto int)
begin
    delete from Productos where codigoProducto = codProducto;
end$$
Delimiter ;
call sp_EliminarProducto(3);

-- BUSCAR PRODUCTO
Delimiter $$
create procedure sp_BuscarProducto (
    in codProducto int)
begin
    select * from Productos where codigoProducto = codProducto;
end$$
Delimiter ;
call sp_BuscarProducto(1);

-- EDITAR PRODUCTO
Delimiter $$
create procedure sp_EditarProducto (
    in codProducto int,
    in nombre varchar(100),
    in descripcion varchar(200),
    in precio decimal(10, 2),
    in stock int)
begin
    update Productos set nombreProducto = nombre, descripcionProducto = descripcion,
        precioProducto = precio, stockProducto = stock
            where codigoProducto = codProducto;
end$$
Delimiter ;
call sp_EditarProducto(1, 'Leche Deslactosada', 'Leche sin lactosa, 1 litro', 28.50, 140);

-- PROCEDIMIENTOS ALMACENADOS (PROVEEDORES) -------------------------
-- AGREGAR PROVEEDOR
Delimiter $$
create procedure sp_AgregarProveedor (
    in nombre varchar(100),
    in contacto varchar(50),
    in telefono varchar(9),
    in email varchar(100))
begin
    insert into Proveedores (nombreProveedor, contactoProveedor, telefonoProveedor, emailProveedor)
    values (nombre, contacto, telefono, email);
end$$
Delimiter ;
call sp_AgregarProveedor('Lácteos del Valle', 'Juan Pérez', '54321098', 'ventas@lacteosdelvalle.com');
call sp_AgregarProveedor('Granos Dorados S.A.', 'María López', '11223344', 'pedidos@granosdorados.com');
call sp_AgregarProveedor('Distribuidora de Carnes El Ganadero', 'Pedro Gómez', '99887766', 'pedidos@ganadero.net');
call sp_AgregarProveedor('Panadería La Espiga', 'Ana Díaz', '66554433', 'contacto@laespiga.com');
call sp_AgregarProveedor('Productos de Limpieza BR', 'Luis Morales', '44332211', 'info@brlimpieza.com');
call sp_AgregarProveedor('Vegetales Frescos La Huerta', 'Sofía Castro', '88776655', 'proveedores@lahuerta.com');
call sp_AgregarProveedor('Bebidas Refrescantes S.A.', 'Manuel Torres', '22113344', 'ventas@bebidasrefrescantes.com');
call sp_AgregarProveedor('Farmacéutica del Sol', 'Elena Vargas', '77665544', 'contacto@farmaceuticadelsol.com');
call sp_AgregarProveedor('Artículos de Hogar H&S', 'Ricardo Ramos', '33221100', 'info@hyhogar.com');
call sp_AgregarProveedor('Embutidos El Roble', 'Fernanda Soto', '55443322', 'pedidos@elroble.com');

-- LISTAR PROVEEDORES
Delimiter $$
create procedure sp_ListarProveedores ()
begin
    select * from Proveedores;
end$$
Delimiter ;
call sp_ListarProveedores();

-- ELIMINAR PROVEEDOR
Delimiter $$
create procedure sp_EliminarProveedor (
    in codProveedor int)
begin
    delete from Proveedores where codigoProveedor = codProveedor;
end$$
Delimiter ;
call sp_EliminarProveedor(2);

-- BUSCAR PROVEEDOR
Delimiter $$
create procedure sp_BuscarProveedor (
    in codProveedor int)
begin
    select * from Proveedores where codigoProveedor = codProveedor;
end$$
Delimiter ;
call sp_BuscarProveedor(1);

-- EDITAR PROVEEDOR
Delimiter $$
create procedure sp_EditarProveedor (
    in codProveedor int,
    in nombre varchar(100),
    in contacto varchar(50),
    in telefono varchar(9),
    in email varchar(100))
begin
    update Proveedores set nombreProveedor = nombre, contactoProveedor = contacto,
        telefonoProveedor = telefono, emailProveedor = email
            where codigoProveedor = codProveedor;
end$$
Delimiter ;
call sp_EditarProveedor(1, 'Lácteos del Valle S.A.', 'Juan Pérez', '55554444', 'ventas@lacteosdelvalle.com');