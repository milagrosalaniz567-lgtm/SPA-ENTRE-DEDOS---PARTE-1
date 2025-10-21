package persistencia;

import modelo.Cliente;
import modelo.Conexion;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class ClienteData {
    private Connection con;

    public ClienteData() {
        con = Conexion.getConexion();
    }

    public void guardarCliente(Cliente cliente) {
        String sql = "INSERT INTO cliente (dni, nombreCompleto, telefono, edad, afecciones, estado) VALUES (?,?,?,?,?,?)";
        try {
            PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
            ps.setInt(1, cliente.getDni());
            ps.setString(2, cliente.getNombreCompleto());
            ps.setString(3, cliente.getTelefono());
            ps.setInt(4, cliente.getEdad());
            ps.setString(5, cliente.getAfecciones());
            ps.setBoolean(6, cliente.isEstado());
            ps.executeUpdate();

            ResultSet rs = ps.getGeneratedKeys();
            if (rs.next()) {
                cliente.setCodCli(rs.getInt(1));
            }
            System.out.println("Cliente agregado con éxito.");
        } catch (SQLException e) {
            System.out.println("Error al guardar cliente: " + e.getMessage());
        }
    }

    public Cliente buscarCliente(int codCli) {
        String sql = "SELECT * FROM cliente WHERE codCli = ?";
        Cliente cliente = null;
        try {
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, codCli);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                cliente = new Cliente(
                    rs.getInt("codCli"),
                    rs.getInt("dni"),
                    rs.getString("nombreCompleto"),
                    rs.getString("telefono"),
                    rs.getInt("edad"),
                    rs.getString("afecciones"),
                    rs.getBoolean("estado")
                );
            }
        } catch (SQLException e) {
            System.out.println("Error al buscar cliente: " + e.getMessage());
        }
        return cliente;
    }

    public List<Cliente> listarClientes() {
        List<Cliente> clientes = new ArrayList<>();
        String sql = "SELECT * FROM cliente";
        try {
            Statement st = con.createStatement();
            ResultSet rs = st.executeQuery(sql);
            while (rs.next()) {
                Cliente cliente = new Cliente(
                    rs.getInt("codCli"),
                    rs.getInt("dni"),
                    rs.getString("nombreCompleto"),
                    rs.getString("telefono"),
                    rs.getInt("edad"),
                    rs.getString("afecciones"),
                    rs.getBoolean("estado")
                );
                clientes.add(cliente);
            }
        } catch (SQLException e) {
            System.out.println("Error al listar clientes: " + e.getMessage());
        }
        return clientes;
    }

    public void actualizarCliente(Cliente cliente) {
        String sql = "UPDATE cliente SET dni=?, nombreCompleto=?, telefono=?, edad=?, afecciones=?, estado=? WHERE codCli=?";
        try {
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, cliente.getDni());
            ps.setString(2, cliente.getNombreCompleto());
            ps.setString(3, cliente.getTelefono());
            ps.setInt(4, cliente.getEdad());
            ps.setString(5, cliente.getAfecciones());
            ps.setBoolean(6, cliente.isEstado());
            ps.setInt(7, cliente.getCodCli());
            ps.executeUpdate();
            System.out.println("Cliente actualizado con éxito.");
        } catch (SQLException e) {
            System.out.println("Error al actualizar cliente: " + e.getMessage());
        }
    }

    public void bajaLogicaCliente(int codCli) {
        String sql = "UPDATE cliente SET estado=0 WHERE codCli=?";
        try {
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, codCli);
            ps.executeUpdate();
            System.out.println("Cliente dado de baja lógica.");
        } catch (SQLException e) {
            System.out.println("Error al dar de baja el cliente: " + e.getMessage());
        }
    }

    public void altaLogicaCliente(int codCli) {
        String sql = "UPDATE cliente SET estado=1 WHERE codCli=?";
        try {
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, codCli);
            ps.executeUpdate();
            System.out.println("Cliente dado de alta.");
        } catch (SQLException e) {
            System.out.println("Error al dar de alta el cliente: " + e.getMessage());
        }
    }

    public void eliminarCliente(int codCli) {
        String sql = "DELETE FROM cliente WHERE codCli=?";
        try {
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, codCli);
            ps.executeUpdate();
            System.out.println("Cliente eliminado definitivamente.");
        } catch (SQLException e) {
            System.out.println("Error al eliminar cliente: " + e.getMessage());
        }
    }

    public List<Cliente> listarClientesActivos() {
        List<Cliente> clientes = new ArrayList<>();
        String sql = "SELECT * FROM cliente WHERE estado=1";
        try {
            Statement st = con.createStatement();
            ResultSet rs = st.executeQuery(sql);
            while (rs.next()) {
                Cliente cliente = new Cliente(
                    rs.getInt("codCli"),
                    rs.getInt("dni"),
                    rs.getString("nombreCompleto"),
                    rs.getString("telefono"),
                    rs.getInt("edad"),
                    rs.getString("afecciones"),
                    rs.getBoolean("estado")
                );
                clientes.add(cliente);
            }
        } catch (SQLException e) {
            System.out.println("Error al listar clientes activos: " + e.getMessage());
        }
        return clientes;
    }
}
