package br.com.struts.model;

import java.util.List;
import org.hibernate.Session;
import org.hibernate.Query;

public class AgendaDAO {

    private Session session;

    public AgendaDAO(Session session) {
        this.session = session;
    }

    public void adiciona(Agenda agenda) {
        session.save(agenda);
    }

    public void deleta(Agenda agenda) {
        session.delete(agenda);
    }

    public void atualiza(Agenda agenda) {
        session.update(agenda);
    }

    public Agenda retorna(Integer idAgenda) {
        return (Agenda) session.get(Agenda.class, idAgenda);
    }

    @SuppressWarnings("unchecked")
    public List<Agenda> listaAgenda() {
        return session.createQuery("FROM Agenda").list();
    }

    public List<Agenda> validaAgenda(String data, String hora, Integer idCliente) {
        String hql = "FROM Agenda WHERE data = :data AND hora = :hora AND clientes.idClientes = :idCliente";
        Query query = session.createQuery(hql);
        query.setParameter("data", data);
        query.setParameter("hora", hora);
        query.setParameter("idCliente", idCliente);
        return query.list();
    }
}
