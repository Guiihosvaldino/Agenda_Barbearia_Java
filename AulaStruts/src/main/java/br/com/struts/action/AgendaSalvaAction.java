package br.com.struts.action;

import com.opensymphony.xwork2.ActionSupport;
import br.com.struts.model.*;
import org.hibernate.Session;
import java.util.List;

public class AgendaSalvaAction extends ActionSupport {

    private static final long serialVersionUID = 1L;

    private Integer idAgenda;
    private Integer idCliente;
    private Integer idProfissional;
    private Integer idServico;
    private Agenda agenda;

    public String execute() {
        Session session = new HibernateUtil().getSession();
        session.beginTransaction();

        try {
            AgendaDAO dao = new AgendaDAO(session);
            Agenda agendaAtual = dao.retorna(idAgenda);

            Clientes c = (Clientes) session.get(Clientes.class, idCliente);
            Profissional p = (Profissional) session.get(Profissional.class, idProfissional);
            Servico s = (Servico) session.get(Servico.class, idServico);

            agendaAtual.setClientes(c);
            agendaAtual.setProfissional(p);
            agendaAtual.setServico(s);
            agendaAtual.setData(agenda.getData());
            agendaAtual.setHora(agenda.getHora());
            agendaAtual.setStatus(agenda.getStatus());

            dao.atualiza(agendaAtual);
            session.getTransaction().commit();

            return SUCCESS;

        } catch (Exception e) {
            session.getTransaction().rollback();
            e.printStackTrace();
            return ERROR;
        } finally {
            session.close();
        }
    }

    // getters e setters
    public Integer getIdAgenda() { return idAgenda; }
    public void setIdAgenda(Integer idAgenda) { this.idAgenda = idAgenda; }

    public Integer getIdCliente() { return idCliente; }
    public void setIdCliente(Integer idCliente) { this.idCliente = idCliente; }

    public Integer getIdProfissional() { return idProfissional; }
    public void setIdProfissional(Integer idProfissional) { this.idProfissional = idProfissional; }

    public Integer getIdServico() { return idServico; }
    public void setIdServico(Integer idServico) { this.idServico = idServico; }

    public Agenda getAgenda() { return agenda; }
    public void setAgenda(Agenda agenda) { this.agenda = agenda; }
}
