
package controlador;
import java.io.IOException;
import java.io.PrintWriter;
import java.math.BigDecimal;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import modelo.Productos;
import modelo.ProductosDAO;
import modelo.Proveedores;
import modelo.ProveedoresDAO;
    
@WebServlet(name = "Controlador", urlPatterns = {"/Controlador"})
    public class Controlador extends HttpServlet {
        Productos productos = new Productos();
        ProductosDAO productosDAO = new ProductosDAO();
        int codProducto;
        
        Proveedores proveedores = new Proveedores();
        ProveedoresDAO proveedoresDAO = new ProveedoresDAO();
        int codProveedor;

        protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String menu = request.getParameter("menu");
        String accion = request.getParameter("accion");

        // Si el menú es null, le asignamos "Productos" como valor predeterminado
        if (menu == null) {
            menu = "Productos";
        }

        if (menu.equals("Principal")) {
            request.getRequestDispatcher("index.jsp").forward(request, response);
        } else if (menu.equals("Productos")) {
            switch (accion) {
                case "Listar":
                    List listaProductos = productosDAO.listar();
                    request.setAttribute("productos", listaProductos);
                    break; // Simplemente sal del switch
                case "Agregar":
                    String nombre = request.getParameter("nombre-producto");
                    String descripcion = request.getParameter("descripcion-producto");
                    String precio = request.getParameter("precio-producto");
                    int stock = Integer.parseInt(request.getParameter("stock-producto"));

                    Productos productos = new Productos();
                    productos.setNombreProducto(nombre);
                    productos.setDescripcionProducto(descripcion);
                    productos.setPrecioProducto(new BigDecimal(precio));
                    productos.setStockProducto(stock);

                    productosDAO.agregar(productos);

                    // Redirigir para evitar problemas al refrescar la página
                    response.sendRedirect("Controlador?menu=Productos&accion=Listar");
                    return;
                case "Editar":
                    int idEditar = Integer.parseInt(request.getParameter("id"));
                    Productos productoSeleccionado = productosDAO.listarId(idEditar);
                    request.setAttribute("productoSeleccionado", productoSeleccionado);
                    List<Productos> listaProductosEditar = productosDAO.listar();
                    request.setAttribute("productos", listaProductosEditar);
                    request.getRequestDispatcher("productos.jsp").forward(request, response);
                    return;
                case "Eliminar":
                    int idEliminar = Integer.parseInt(request.getParameter("id"));
                    productosDAO.eliminar(idEliminar);
                    response.sendRedirect("Controlador?menu=Productos&accion=Listar");
                    return; // Detener la ejecucion
                case "Actualizar":
                    int idActualizar = Integer.parseInt(request.getParameter("codigo-producto"));
                    String nombreActualizar = request.getParameter("nombre-producto");
                    String descripcionActualizar = request.getParameter("descripcion-producto");
                    String precioActualizar = request.getParameter("precio-producto");
                    int stockActualizar = Integer.parseInt(request.getParameter("stock-producto"));

                    Productos productoActualizado = new Productos();
                    productoActualizado.setCodigoProducto(idActualizar);
                    productoActualizado.setNombreProducto(nombreActualizar);
                    productoActualizado.setDescripcionProducto(descripcionActualizar);
                    productoActualizado.setPrecioProducto(new BigDecimal(precioActualizar));
                    productoActualizado.setStockProducto(stockActualizar);
                    
                    productosDAO.editar(productoActualizado);
                    response.sendRedirect("Controlador?menu=Productos&accion=Listar");
                    return; // Detener la ejecucion
                default:
                    List<Productos> listaDefault = productosDAO.listar();
                    request.setAttribute("productos", listaDefault);
                    break;
            }
            request.getRequestDispatcher("productos.jsp").forward(request, response);
        } else if (menu.equals("Proveedores")) {
            switch (accion) {
                case "Listar":
                    List<Proveedores> listaProveedores = proveedoresDAO.listar();
                    request.setAttribute("proveedores", listaProveedores);
                    break;
                case "Agregar":
                    String nombre = request.getParameter("nombre-proveedor");
                    String contacto = request.getParameter("contacto-proveedor");
                    String telefono = request.getParameter("telefono-proveedor");
                    String email = request.getParameter("email-proveedor");
                    
                    Proveedores nuevoProveedor = new Proveedores();
                    nuevoProveedor.setNombreProveedor(nombre);
                    nuevoProveedor.setContactoProveedor(contacto);
                    nuevoProveedor.setTelefonoProveedor(telefono);
                    nuevoProveedor.setEmailProveedor(email);
                    
                    proveedoresDAO.agregar(nuevoProveedor);
                    response.sendRedirect("Controlador?menu=Proveedores&accion=Listar");
                    return;
                case "Eliminar":
                    int idEliminar = Integer.parseInt(request.getParameter("id"));
                    proveedoresDAO.eliminar(idEliminar);
                    response.sendRedirect("Controlador?menu=Proveedores&accion=Listar");
                    return;
                case "Editar":
                    int idEditar = Integer.parseInt(request.getParameter("id"));
                    Proveedores proveedorSeleccionado = proveedoresDAO.listarId(idEditar);
                    request.setAttribute("proveedorSeleccionado", proveedorSeleccionado);
                    List<Proveedores> listaProveedoresEditar = proveedoresDAO.listar();
                    request.setAttribute("proveedores", listaProveedoresEditar);
                    request.getRequestDispatcher("proveedores.jsp").forward(request, response);
                    return;
                case "Actualizar":
                    int idActualizar = Integer.parseInt(request.getParameter("codigo-proveedor"));
                    String nombreActualizar = request.getParameter("nombre-proveedor");
                    String contactoActualizar = request.getParameter("contacto-proveedor");
                    String telefonoActualizar = request.getParameter("telefono-proveedor");
                    String emailActualizar = request.getParameter("email-proveedor");

                    Proveedores proveedorActualizado = new Proveedores();
                    proveedorActualizado.setCodigoProveedor(idActualizar);
                    proveedorActualizado.setNombreProveedor(nombreActualizar);
                    proveedorActualizado.setContactoProveedor(contactoActualizar);
                    proveedorActualizado.setTelefonoProveedor(telefonoActualizar);
                    proveedorActualizado.setEmailProveedor(emailActualizar);
                    
                    proveedoresDAO.editar(proveedorActualizado);
                    response.sendRedirect("Controlador?menu=Proveedores&accion=Listar");
                    return;
                default:
                    List<Proveedores> listaDefault = proveedoresDAO.listar();
                    request.setAttribute("proveedores", listaDefault);
                    break;
            }
            request.getRequestDispatcher("proveedores.jsp").forward(request, response);
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
