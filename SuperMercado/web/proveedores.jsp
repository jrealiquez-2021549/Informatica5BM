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
            <h1 class="users-title">Proveedores</h1>

            <!-- Formulario para Agregar y Actualizar Proveedores -->
            <form id="form-proveedores" class="users-form" action="Controlador" method="POST">
                <input type="hidden" name="menu" value="Proveedores" />
                <!-- Campo oculto para almacenar el código del proveedor a editar/actualizar -->
                <input type="hidden" id="codigo-proveedor" name="codigo-proveedor" value="${proveedorSeleccionado.codigoProveedor}" />

                <div class="form-group">
                    <label for="nombre-proveedor"><strong>Nombre de Proveedor:</strong></label>
                    <input type="text" id="nombre-proveedor" name="nombre-proveedor" placeholder="Ej. Granos Dorados S.A." required value="${proveedorSeleccionado.nombreProveedor}"/>
                </div>

                <div class="form-group">
                    <label for="contacto-proveedor"><strong>Contacto:</strong></label>
                    <input type="text" id="contacto-proveedor" name="contacto-proveedor" placeholder="Ej. María López" required value="${proveedorSeleccionado.contactoProveedor}"/>
                </div>

                <div class="form-group">
                    <label for="telefono-proveedor"><strong>Teléfono:</strong></label>
                    <input type="text" id="telefono-proveedor" name="telefono-proveedor" placeholder="Ej. 11223344" required value="${proveedorSeleccionado.telefonoProveedor}"/>
                </div>

                <div class="form-group">
                    <label for="email-proveedor"><strong>Email:</strong></label>
                    <input type="email" id="email-proveedor" name="email-proveedor" placeholder="Ej. pedidos@granosdorados.com" required value="${proveedorSeleccionado.emailProveedor}"/>
                </div>

                <div class="crud-buttons">
                    <!-- El valor del botón "Agregar" se usará en el controlador -->
                    <button type="submit" form="form-proveedores" name="accion" value="Agregar" class="btn-crud">Agregar</button>
                    <!-- El valor del botón "Actualizar" se usará en el controlador -->
                    <button type="submit" form="form-proveedores" name="accion" value="Actualizar" class="btn-crud">Actualizar</button>
                </div>
            </form>

            <div class="table-wrapper">
                <table class="users-table">
                    <thead>
                        <tr>
                            <th>Código Proveedor</th>
                            <th>Nombre</th>
                            <th>Contacto</th>
                            <th>Teléfono</th>
                            <th>Email</th>
                            <th>Acciones</th>
                        </tr>
                    </thead>
                    <tbody>
                        <!-- Itera sobre la lista de proveedores y los muestra en la tabla -->
                        <c:forEach var="proveedor" items="${proveedores}">
                            <tr>
                                <td>${proveedor.codigoProveedor}</td>
                                <td>${proveedor.nombreProveedor}</td>
                                <td>${proveedor.contactoProveedor}</td>
                                <td>${proveedor.telefonoProveedor}</td>
                                <td>${proveedor.emailProveedor}</td>
                                <td>
                                    <!-- Enlace de Editar que llama a la acción de Editar en el controlador -->
                                    <a href="Controlador?menu=Proveedores&accion=Editar&id=${proveedor.codigoProveedor}" class="btn-crud">Editar</a>
                                    <!-- Enlace de Eliminar que envía la solicitud al controlador con el ID del proveedor -->
                                    <a href="Controlador?menu=Proveedores&accion=Eliminar&id=${proveedor.codigoProveedor}" class="btn-crud">Eliminar</a>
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