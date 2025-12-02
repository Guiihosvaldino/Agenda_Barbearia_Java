package br.com.struts.action;

import java.util.List;

import org.apache.struts2.convention.annotation.Action;
import org.apache.struts2.convention.annotation.Result;
import org.hibernate.Session;

import com.opensymphony.xwork2.ActionSupport;

import br.com.struts.model.HibernateUtil;
import br.com.struts.model.Servico;
import br.com.struts.model.ServicoDAO;

public class ServicoConsultaAction extends ActionSupport {

    private static final long serialVersionUID = 1L;

    private List<Servico> listaServicos;

    public List<Servico> getListaServicos() {
        return listaServicos;
    }

    @Action(
        value = "consulta_servico",
        results = {
            @Result(name = "ok", location = "/consulta_servico.jsp")
        }
    )
    public String execute() {

        Session session = new HibernateUtil().getSession();
        session.beginTransaction();

        try {
            ServicoDAO dao = new ServicoDAO(session);
            listaServicos = dao.listaServicos();

            session.getTransaction().commit();
        } catch (Exception e) {
            e.printStackTrace();
            session.getTransaction().rollback();
        } finally {
            session.close();
        }

        return "ok";
    }
}
