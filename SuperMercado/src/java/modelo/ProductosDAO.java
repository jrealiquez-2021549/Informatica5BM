
package modelo;
import config.Conexion;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class ProductosDAO {
    Conexion cn = new Conexion();
    Connection con;
    PreparedStatement ps;
    ResultSet rs;
    int resp;
    
    public List<Productos> listar() {
        String sql = "call sp_ListarProductos()";
        List<Productos> listaProductos = new ArrayList<>();
        try {
            con = cn.Conexion();
            ps = con.prepareStatement(sql);
            rs = ps.executeQuery();

            while (rs.next()) {
                Productos pr = new Productos();
                pr.setCodigoProducto(rs.getInt(1));
                pr.setNombreProducto(rs.getString(2));
                pr.setDescripcionProducto(rs.getString(3));
                pr.setPrecioProducto(rs.getBigDecimal(4));
                pr.setStockProducto(rs.getInt(5));
                listaProductos.add(pr);
            }
        } catch (Exception e) {
            System.out.println("Error en listar detalles: " + e.getMessage());
            e.printStackTrace();
        }
        return listaProductos;
    }
    
    public int agregar(Productos pr){
        String sql = "call sp_AgregarProducto(?, ?, ?, ?);";
        try {
            con = cn.Conexion();
            ps = con.prepareStatement(sql);
            ps.setString(1,pr.getNombreProducto());
            ps.setString(2,pr.getDescripcionProducto());
            ps.setBigDecimal(3,pr.getPrecioProducto());
            ps.setInt(4,pr.getStockProducto());
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return resp;
    }
    
    // Metodo para buscar un producto por su codigo
    public Productos buscar(int id) {
        String sql = "call sp_BuscarProducto(?);";
        Productos pr = new Productos();
        try {
            con = cn.Conexion();
            ps = con.prepareStatement(sql);
            ps.setInt(1, id);
            rs = ps.executeQuery();
            if (rs.next()) {
                pr.setCodigoProducto(rs.getInt(1));
                pr.setNombreProducto(rs.getString(2));
                pr.setDescripcionProducto(rs.getString(3));
                pr.setPrecioProducto(rs.getBigDecimal(4));
                pr.setStockProducto(rs.getInt(5));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            try {
                if (rs != null) rs.close();
                if (ps != null) ps.close();
                if (con != null) con.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
        return pr;
    }
    
    // Metodo para editar un producto existente
    public int editar(Productos pr) {
        String sql = "call sp_EditarProducto(?, ?, ?, ?, ?);";
        try {
            con = cn.Conexion();
            ps = con.prepareStatement(sql);
            ps.setInt(1, pr.getCodigoProducto());
            ps.setString(2, pr.getNombreProducto());
            ps.setString(3, pr.getDescripcionProducto());
            ps.setBigDecimal(4, pr.getPrecioProducto());
            ps.setInt(5, pr.getStockProducto());
            resp = ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            try {
                if (ps != null) ps.close();
                if (con != null) con.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
        return resp;
    }
    
    // Metodo para eliminar un producto
    public int eliminar(int id) {
        String sql = "call sp_EliminarProducto(?);";
        try {
            con = cn.Conexion();
            ps = con.prepareStatement(sql);
            ps.setInt(1, id);
            resp = ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            try {
                if (ps != null) ps.close();
                if (con != null) con.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
        return resp;
    }
    
    public Productos listarId(int id) {
        String sql = "call sp_BuscarProducto(?);";
        Productos pr = new Productos();
        try {
            con = cn.Conexion();
            ps = con.prepareStatement(sql);
            ps.setInt(1, id);
            rs = ps.executeQuery();
            if (rs.next()) {
                pr.setCodigoProducto(rs.getInt(1));
                pr.setNombreProducto(rs.getString(2));
                pr.setDescripcionProducto(rs.getString(3));
                pr.setPrecioProducto(rs.getBigDecimal(4));
                pr.setStockProducto(rs.getInt(5));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            try {
                if (rs != null) rs.close();
                if (ps != null) ps.close();
                if (con != null) con.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
        return pr;
    }
}
