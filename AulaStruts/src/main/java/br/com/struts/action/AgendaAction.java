package br.com.struts.action;

import java.util.List;

import org.apache.struts2.convention.annotation.Action;
import org.apache.struts2.convention.annotation.Result;
import org.hibernate.HibernateException;
import org.hibernate.Session;

import com.opensymphony.xwork2.ActionSupport;

import br.com.struts.model.Agenda;
import br.com.struts.model.AgendaDAO;
import br.com.struts.model.Clientes;
import br.com.struts.model.HibernateUtil;
import br.com.struts.model.Profissional;
import br.com.struts.model.Servico;

public class AgendaAction extends ActionSupport {

    private static final long serialVersionUID = 1L;

    private Agenda agenda = new Agenda();
    private List<Agenda> listaAgenda;

    private Integer idClientes;
    private Integer idProfissional;
    private Integer idServico;

   
    public Agenda getAgenda() { return agenda; }
    public void setAgenda(Agenda agenda) { this.agenda = agenda; }
    public List<Agenda> getListaAgenda() { return listaAgenda; }
    public Integer getIdClientes() { return idClientes; }
    public void setIdClientes(Integer idClientes) { this.idClientes = idClientes; }
    public Integer getIdProfissional() { return idProfissional; }
    public void setIdProfissional(Integer idProfissional) { this.idProfissional = idProfissional; }
    public Integer getIdServico() { return idServico; }
    public void setIdServico(Integer idServico) { this.idServico = idServico; }


    @Action(
        value = "consulta_agenda",
        results = {
            @Result(name = "ok", location = "/agenda_consulta.jsp")
        }
    )
    public String listar() {
        Session session = null;
        try {
            session = new HibernateUtil().getSession();
            session.beginTransaction();

            AgendaDAO dao = new AgendaDAO(session);
            listaAgenda = dao.listaAgenda();

            session.getTransaction().commit();
            return "ok";
        } catch (Exception e) {
            e.printStackTrace();
            if (session != null) session.getTransaction().rollback();
            return "erro";
        } finally {
            if (session != null) session.close();
        }
    }

    
    @Action(
        value = "adicionaAgenda",
        results = {
            @Result(name = "ok", location = "/msg_gravacao_ok.jsp"),
            @Result(name = "erro", location = "/msg_gravacao_erro.jsp")
        }
    )
    public String adiciona() {
        Session session = null;
        try {
            session = new HibernateUtil().getSession();
            session.beginTransaction();

            
            Clientes c = (Clientes) session.get(Clientes.class, idClientes);
            Profissional p = (Profissional) session.get(Profissional.class, idProfissional);
            Servico s = (Servico) session.get(Servico.class, idServico);

            agenda.setClientes(c);
            agenda.setProfissional(p);
            agenda.setServico(s);
            agenda.setStatus("PENDENTE");

            AgendaDAO dao = new AgendaDAO(session);
            dao.adiciona(agenda);

            session.getTransaction().commit();
            return "ok";
        } catch (HibernateException ex) {
            ex.printStackTrace();
            if (session != null) session.getTransaction().rollback();
            return "erro";
        } finally {
            if (session != null) session.close();
        }
    }

   
    @Action(
        value = "removeAgenda",
        results = {
            @Result(name = "ok", location = "consulta_agenda", type = "redirect"),
            @Result(name = "erro", location = "/msg_gravacao_erro.jsp")
        }
    )
    public String remover() {
        Session session = null;
        try {
            session = new HibernateUtil().getSession();
            session.beginTransaction();

            AgendaDAO dao = new AgendaDAO(session);
            Agenda a = dao.retorna(agenda.getIdAgenda());

            if (a != null) dao.deleta(a);

            session.getTransaction().commit();
            return "ok";
        } catch (Exception e) {
            e.printStackTrace();
            if (session != null) session.getTransaction().rollback();
            return "erro";
        } finally {
            if (session != null) session.close();
        }
    }
}
