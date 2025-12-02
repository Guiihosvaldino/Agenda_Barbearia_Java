package br.com.struts.action;

import org.apache.struts2.convention.annotation.Action;
import org.apache.struts2.convention.annotation.Result;
import org.hibernate.HibernateException;
import org.hibernate.Session;

import br.com.struts.model.HibernateUtil;
import br.com.struts.model.Servico;
import br.com.struts.model.ServicoDAO;

import com.opensymphony.xwork2.ActionSupport;

public class ServicoAction extends ActionSupport {

    private static final long serialVersionUID = -6172869639486013684L;
    
    private Servico servico = new Servico();

    public Servico getServico() {
        return servico;
    }

    public void setServico(Servico servico) {
        this.servico = servico;
    }

    @Action(
        value = "adicionaServico",
        results = {
            @Result(name = "ok", location = "/msg_gravacao_ok.jsp"),
            @Result(name = "erro", location = "/msg_gravacao_erro.jsp")
        }
    )
    public String adicionaServico() {
        String retorno;

        try {
            Session session = new HibernateUtil().getSession();
            session.beginTransaction();

            ServicoDAO dao = new ServicoDAO(session);
            dao.adiciona(servico);

            session.getTransaction().commit();
            session.close();

            retorno = "ok";

        } catch (HibernateException ex) {
            ex.printStackTrace();
            retorno = "erro";
        }

        return retorno;
    }
}
