package br.com.struts.action;

import java.util.List;
import org.apache.struts2.convention.annotation.Action;
import org.apache.struts2.convention.annotation.Result;
import org.hibernate.Session;

import com.opensymphony.xwork2.ActionSupport;

import br.com.struts.model.HibernateUtil;
import br.com.struts.model.Profissional;
import br.com.struts.model.ProfissionalDAO;

public class ProfissionalConsultaAction extends ActionSupport {

    private static final long serialVersionUID = 1L;

    private List<Profissional> listaProfissionais;

    public List<Profissional> getListaProfissionais() {
        return listaProfissionais;
    }

    @Action(
        value = "consulta_profissional",
        results = {
            @Result(name = "ok", location = "/consulta_profissional.jsp")
        }
    )
    public String execute() {

        Session session = new HibernateUtil().getSession();
        session.beginTransaction();

        try {
            ProfissionalDAO dao = new ProfissionalDAO(session);
            listaProfissionais = dao.listarProfissionais();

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
