<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Kinal Toy's (Cuentas)</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css" integrity="sha512-Evv84Mr4kqVGRNSgIGL/F/aIDqQb7xQ2vcrdIwxfjThSH8CSR7PBEakCr51Ck+w+/U6swU2Im1vVX0SVk9ABhg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
    <link rel="icon" href="img/kinal-toys.png">
    <link rel="stylesheet" href="css/supermercado.css">
    <link rel="stylesheet" href="css/crud.css">
</head>
<body>
    <header>
        <div class="container-hero">
            <div class="container hero">

                <div class="container-logo">
                    <h1 class="logo"><a href="#">Mercado Fresco</a></h1>
                </div>

                <div class="container-user">
                    <div class="search-box">
                        <input type="search" placeholder="Buscar productos...">
                        <button class="btn-search"><i class="fa-solid fa-magnifying-glass"></i></button>
                    </div>
                    <div class="user-menu">
                        <i class="fa-solid fa-user"></i>
                    </div>
                </div>
            </div>
        </div>

        <div class="container-navbar">
            <nav class="navbar container">
                <ul class="menu">
                    <li><a href="Controlador?menu=Principal">Inicio</a></li>
                    <li><a href="Controlador?menu=Productos&accion=Listar">Productos</a></li>
                    <li><a href="Controlador?menu=Proveedores&accion=Listar">Proveedores</a></li>
                    <li><a href="#">Categorias</a></li>
                    <li><a href="#">Empleados</a></li>
                </ul>
            </nav>
        </div>
    </header>

    <main class="main-users">
        <section class="users-section container">
            <h1 class="users-title">Productos</h1>
            
            <!-- Formulario para Agregar y Actualizar Productos -->
            <form id="form-productos" class="users-form" action="Controlador" method="POST">
                <input type="hidden" name="menu" value="Productos" />
                <!-- Campo oculto para almacenar el código del producto a editar/actualizar -->
                <input type="hidden" id="codigo-producto" name="codigo-producto" value="${productoSeleccionado.codigoProducto}" />

                <div class="form-group">
                    <label for="nombre-producto"><strong>Nombre de Producto:</strong></label>
                    <input type="text" id="nombre-producto" name="nombre-producto" placeholder="Ej. Cereales Kellogg's" required value="${productoSeleccionado.nombreProducto}"/>
                </div>

                <div class="form-group">
                    <label for="descripcion-producto"><strong>Descripción del producto:</strong></label>
                    <input type="text" id="descripcion-producto" name="descripcion-producto" placeholder="Ej. Es el auténtico cereal elaborado con granos de maíz 100%..." required value="${productoSeleccionado.descripcionProducto}"/>
                </div>

                <div class="form-group">
                    <label for="precio-producto"><strong>Precio:</strong></label>
                    <input type="number" step="0.01" id="precio-producto" name="precio-producto" placeholder="Ej. 203.44" required value="${productoSeleccionado.precioProducto}"/>
                </div>

                <div class="form-group">
                    <label for="stock-producto"><strong>Stock:</strong></label>
                    <input type="number" id="stock-producto" name="stock-producto" placeholder="Ej. 34" required value="${productoSeleccionado.stockProducto}"/>
                </div>

                <div class="crud-buttons">
                    <!-- El valor del botón "Agregar" se usará en el controlador -->
                    <button type="submit" form="form-productos" name="accion" value="Agregar" class="btn-crud">Agregar</button>
                    <!-- El valor del botón "Actualizar" se usará en el controlador -->
                    <button type="submit" form="form-productos" name="accion" value="Actualizar" class="btn-crud">Actualizar</button>
                </div>
            </form>

            <div class="table-wrapper">
                <table class="users-table">
                    <thead>
                        <tr>
                            <th>Código Producto</th>
                            <th>Nombre</th>
                            <th>Descripción</th>
                            <th>Precio</th>
                            <th>Stock</th>
                            <th>Acciones</th>
                        </tr>
                    </thead>
                    <tbody>
                        <!-- Itera sobre la lista de productos y los muestra en la tabla -->
                        <c:forEach var="producto" items="${productos}">
                            <tr>
                                <td>${producto.codigoProducto}</td>
                                <td>${producto.nombreProducto}</td>
                                <td>${producto.descripcionProducto}</td>
                                <td>${producto.precioProducto}</td>
                                <td>${producto.stockProducto}</td>
                                <td>
                                    <!-- Enlace de Editar que llama a la acción de Editar en el controlador -->
                                    <a href="Controlador?menu=Productos&accion=Editar&id=${producto.codigoProducto}" class="btn-crud">Editar</a>
                                    <!-- Enlace de Eliminar que envía la solicitud al controlador con el ID del producto -->
                                    <a href="Controlador?menu=Productos&accion=Eliminar&id=${producto.codigoProducto}" class="btn-crud">Eliminar</a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </section>
    </main>

    <footer class="footer">
        <div class="container container-footer">
            <div class="menu-footer">
                <div class="contact-info">
                    <p class="title-footer">Información de Contacto</p>
                    <ul>
                        <li><i class="fa-solid fa-location-dot"></i> Dirección: 71 Pennington Lane, Guatemala</li>
                        <li><i class="fa-solid fa-phone"></i> Teléfono: 123-456-7890</li>
                        <li><i class="fa-solid fa-envelope"></i> Email: info@mercadofresco.com</li>
                    </ul>
                    <div class="social-icons">
                        <span class="facebook"><i class="fa-brands fa-facebook-f"></i></span>
                        <span class="twitter"><i class="fa-brands fa-twitter"></i></span>
                        <span class="instagram"><i class="fa-brands fa-instagram"></i></span>
                    </div>
                </div>

                <div class="information">
                    <p class="title-footer">Información</p>
                    <ul>
                        <li><a href="#">Acerca de Nosotros</a></li>
                        <li><a href="#">Términos y condiciones</a></li>
                        <li><a href="#">Politicas de Privacidad</a></li>
                        <li><a href="#">Preguntas Frecuentes</a></li>
                    </ul>
                </div>

                <div class="my-account">
                    <p class="title-footer">Mi cuenta</p>
                    <ul>
                        <li><a href="#">Mi cuenta</a></li>
                        <li><a href="#">Historial de compras</a></li>
                        <li><a href="#">Mi carrito</a></li>
                        <li><a href="#">Lista de deseos</a></li>
                    </ul>
                </div>

                <div class="newsletter">
                    <p class="title-footer">Boletín informativo</p>
                    <div class="content">
                        <p>
                            Suscríbete a nuestros boletines ahora y mantente al
                            día con nuevas ofertas exclusivas.
                        </p>
                        <input type="email" placeholder="Ingresa el correo aquí...">
                        <button>Suscríbete</button>
                    </div>
                </div>
            </div>

            <div class="copyright">
                <p>
                    Mercado Fresco &copy; 2025
                </p>
                <img src="img/payment.png" alt="Pagos">
            </div>
        </div>
    </footer>
</body>
</html>