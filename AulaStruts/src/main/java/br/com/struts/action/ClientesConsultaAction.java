package br.com.struts.action;

import java.util.List;

import org.apache.struts2.convention.annotation.Action;
import org.apache.struts2.convention.annotation.Result;
import com.opensymphony.xwork2.ActionSupport;

import org.hibernate.Session;

import br.com.struts.model.Clientes;
import br.com.struts.model.ClientesDAO;
import br.com.struts.model.HibernateUtil;

public class ClientesConsultaAction extends ActionSupport {

    private static final long serialVersionUID = 1L;

    private List<Clientes> lista;
    private String filtro;

    public List<Clientes> getLista() {
        return lista;
    }

    public String getFiltro() {
        return filtro;
    }

    public void setFiltro(String filtro) {
        this.filtro = filtro;
    }

    @Action(value = "cliente_busca",
        results = {
            @Result(name = "OK", location = "/clientes_consulta.jsp")
        }
    )
    public String execute() {

        Session session = new HibernateUtil().getSession();
        session.beginTransaction();

        try {
            ClientesDAO dao = new ClientesDAO(session);

            if (filtro == null || filtro.trim().equals("")) {

                // Lista todos
                lista = dao.listaClientes();

            } else {

                // Busca por nome ou telefone
                lista = session
                        .createQuery("FROM Clientes WHERE nome LIKE :filtro OR telefone LIKE :filtro")
                        .setParameter("filtro", "%" + filtro + "%")
                        .list();
            }

            session.getTransaction().commit();

        } catch (Exception e) {
            session.getTransaction().rollback();
            e.printStackTrace();
        } finally {
            session.close();
        }

        return "OK";
    }
}
