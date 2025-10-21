
//PROYECTO: SPA ENTRE DEDOS - PARTE 1
//GRUPO: 8
//INTEGRANTES:
//- Cristian Rivero
//- Milagros Alaniz
//- Alejo Mango
//- Pablo Mango

package vistas;

import modelo.Cliente;
import persistencia.ClienteData;

public class Main {
    public static void main(String[] args) {
        ClienteData clienteData = new ClienteData();

        System.out.println("========== SPA ENTRE DEDOS ==========");
        System.out.println("Test ABM de Clientes");
        System.out.println("====================================\n");

        System.out.println("1. GUARDANDO NUEVOS CLIENTES:");
        Cliente c1 = new Cliente(80123456, "Cristian Rivero", "3572-555666", 40, "Ninguna", true);
        Cliente c2 = new Cliente(81234567, "Milagros Alaniz", "3572-666777", 29, "Estrés", true);
        Cliente c3 = new Cliente(82345678, "Alejo Mango", "3572-777888", 55, "Contracturas", true);
        Cliente c4 = new Cliente(83345679, "Pablo Mango", "3572-888999", 35, "Ninguna", true);

        clienteData.guardarCliente(c1);
        clienteData.guardarCliente(c2);
        clienteData.guardarCliente(c3);
        clienteData.guardarCliente(c4);
        System.out.println();

        System.out.println("2. BUSCANDO CLIENTE CON ID 1:");
        Cliente buscado = clienteData.buscarCliente(1);
        if (buscado != null) {
            System.out.println("Encontrado: " + buscado);
        } else {
            System.out.println("Cliente no encontrado");
        }
        System.out.println();

        System.out.println("3. LISTADO DE TODOS LOS CLIENTES:");
        for (Cliente cl : clienteData.listarClientes()) {
            System.out.println(cl);
        }
        System.out.println();

        System.out.println("4. ACTUALIZANDO CLIENTE:");
        if (buscado != null) {
            buscado.setTelefono("3572-999000");
            buscado.setAfecciones("Dolor lumbar");
            clienteData.actualizarCliente(buscado);
        }
        System.out.println();

        System.out.println("5. LISTADO DE CLIENTES ACTIVOS:");
        for (Cliente cl : clienteData.listarClientesActivos()) {
            System.out.println(cl);
        }
        System.out.println();

        System.out.println("6. DANDO DE BAJA LÓGICA AL CLIENTE ID 2:");
        clienteData.bajaLogicaCliente(2);
        System.out.println();

        System.out.println("7. LISTADO DE CLIENTES ACTIVOS (DESPUÉS DE BAJA):");
        for (Cliente cl : clienteData.listarClientesActivos()) {
            System.out.println(cl);
        }
        System.out.println();

        System.out.println("8. DANDO DE ALTA AL CLIENTE ID 2:");
        clienteData.altaLogicaCliente(2);
        System.out.println();

        System.out.println("9. VERIFICANDO CLIENTE REACTIVADO:");
        Cliente reactivado = clienteData.buscarCliente(2);
        if (reactivado != null) {
            System.out.println(reactivado + " - Estado: " + (reactivado.isEstado() ? "Activo" : "Inactivo"));
        }
        System.out.println();

        System.out.println("====================================");
        System.out.println("Test completado exitosamente");
        System.out.println("====================================");
    }
}
