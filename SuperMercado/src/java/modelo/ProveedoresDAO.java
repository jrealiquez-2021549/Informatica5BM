
package modelo;
import config.Conexion;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class ProveedoresDAO {
    Conexion cn = new Conexion();
    Connection con;
    PreparedStatement ps;
    ResultSet rs;
    int resp;

    // Método para listar todos los proveedores
    public List<Proveedores> listar() {
        String sql = "call sp_ListarProveedores()";
        List<Proveedores> listaProveedores = new ArrayList<>();
        try {
            con = cn.Conexion();
            ps = con.prepareStatement(sql);
            rs = ps.executeQuery();
            while (rs.next()) {
                Proveedores pr = new Proveedores();
                pr.setCodigoProveedor(rs.getInt(1));
                pr.setNombreProveedor(rs.getString(2));
                pr.setContactoProveedor(rs.getString(3));
                pr.setTelefonoProveedor(rs.getString(4));
                pr.setEmailProveedor(rs.getString(5));
                listaProveedores.add(pr);
            }
        } catch (Exception e) {
            System.out.println("Error en listar proveedores: " + e.getMessage());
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
        return listaProveedores;
    }

    // Método para agregar un nuevo proveedor
    public int agregar(Proveedores pr) {
        String sql = "call sp_AgregarProveedor(?, ?, ?, ?)";
        try {
            con = cn.Conexion();
            ps = con.prepareStatement(sql);
            ps.setString(1, pr.getNombreProveedor());
            ps.setString(2, pr.getContactoProveedor());
            ps.setString(3, pr.getTelefonoProveedor());
            ps.setString(4, pr.getEmailProveedor());
            ps.executeUpdate();
        } catch (Exception e) {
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

    // Método para buscar un proveedor por su código
    public Proveedores listarId(int id) {
        String sql = "call sp_BuscarProveedor(?)";
        Proveedores pr = new Proveedores();
        try {
            con = cn.Conexion();
            ps = con.prepareStatement(sql);
            ps.setInt(1, id);
            rs = ps.executeQuery();
            if (rs.next()) {
                pr.setCodigoProveedor(rs.getInt(1));
                pr.setNombreProveedor(rs.getString(2));
                pr.setContactoProveedor(rs.getString(3));
                pr.setTelefonoProveedor(rs.getString(4));
                pr.setEmailProveedor(rs.getString(5));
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

    // Método para editar un proveedor existente
    public int editar(Proveedores pr) {
        String sql = "call sp_EditarProveedor(?, ?, ?, ?, ?)";
        try {
            con = cn.Conexion();
            ps = con.prepareStatement(sql);
            ps.setInt(1, pr.getCodigoProveedor());
            ps.setString(2, pr.getNombreProveedor());
            ps.setString(3, pr.getContactoProveedor());
            ps.setString(4, pr.getTelefonoProveedor());
            ps.setString(5, pr.getEmailProveedor());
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

    // Método para eliminar un proveedor
    public int eliminar(int id) {
        String sql = "call sp_EliminarProveedor(?)";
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
}