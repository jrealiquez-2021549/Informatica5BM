
package modelo;

public class Proveedores {
    private int codigoProveedor;
    private String nombreProveedor;
    private String contactoProveedor;
    private String telefonoProveedor;
    private String emailProveedor;

    public Proveedores() {
    }

    public Proveedores(int codigoProveedor, String nombreProveedor, String contactoProveedor, String telefonoProveedor, String emailProveedor) {
        this.codigoProveedor = codigoProveedor;
        this.nombreProveedor = nombreProveedor;
        this.contactoProveedor = contactoProveedor;
        this.telefonoProveedor = telefonoProveedor;
        this.emailProveedor = emailProveedor;
    }

    public int getCodigoProveedor() {
        return codigoProveedor;
    }

    public void setCodigoProveedor(int codigoProveedor) {
        this.codigoProveedor = codigoProveedor;
    }

    public String getNombreProveedor() {
        return nombreProveedor;
    }

    public void setNombreProveedor(String nombreProveedor) {
        this.nombreProveedor = nombreProveedor;
    }

    public String getContactoProveedor() {
        return contactoProveedor;
    }

    public void setContactoProveedor(String contactoProveedor) {
        this.contactoProveedor = contactoProveedor;
    }

    public String getTelefonoProveedor() {
        return telefonoProveedor;
    }

    public void setTelefonoProveedor(String telefonoProveedor) {
        this.telefonoProveedor = telefonoProveedor;
    }

    public String getEmailProveedor() {
        return emailProveedor;
    }

    public void setEmailProveedor(String emailProveedor) {
        this.emailProveedor = emailProveedor;
    }

    @Override
    public String toString() {
        return "Proveedores{" + "codigoProveedor=" + codigoProveedor + ", nombreProveedor=" + nombreProveedor + ", contactoProveedor=" + contactoProveedor + ", telefonoProveedor=" + telefonoProveedor + ", emailProveedor=" + emailProveedor + '}';
    }
}
