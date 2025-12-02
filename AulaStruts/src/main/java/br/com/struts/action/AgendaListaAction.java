package br.com.struts.action;

import java.util.List;

import org.apache.struts2.convention.annotation.Action;
import org.apache.struts2.convention.annotation.Result;
import org.hibernate.Session;

import com.opensymphony.xwork2.ActionSupport;

import br.com.struts.model.Agenda;
import br.com.struts.model.AgendaDAO;
import br.com.struts.model.HibernateUtil;

public class AgendaListaAction extends ActionSupport {

    private List<Agenda> listaAgenda;

    public List<Agenda> getListaAgenda() {
        return listaAgenda;
    }

    @Action(
        value = "agenda_lista",
        results = {
            @Result(name = "ok", location = "/agenda_lista.jsp")
        }
    )
    public String execute() {

        Session session = new HibernateUtil().getSession();
        session.beginTransaction();

        AgendaDAO dao = new AgendaDAO(session);
        listaAgenda = dao.listaAgenda();

        session.getTransaction().commit();
        session.close();

        return "ok";
    }
}
