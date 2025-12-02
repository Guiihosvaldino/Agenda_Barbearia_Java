package br.com.struts.model;

import java.util.List;
import org.hibernate.Session;

public class ClientesDAO {

    private Session session;

    public ClientesDAO(Session session) {
        this.session = session;
    }

    public void adiciona(Clientes cliente) {
        this.session.save(cliente);
    }

    public void deleta(Clientes cliente) {
        this.session.delete(cliente);
    }

    public void atualiza(Clientes cliente) {
        this.session.update(cliente);
    }

    public Clientes retorna(Integer idClientes) {
        return (Clientes) this.session.get(Clientes.class, idClientes);
    }

    @SuppressWarnings("unchecked")
    public List<Clientes> listaClientes() {
        return (List<Clientes>) this.session.createQuery("from Clientes").list();
    }
}
