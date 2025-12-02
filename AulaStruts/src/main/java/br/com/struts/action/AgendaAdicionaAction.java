package br.com.struts.action;

import java.util.List;

import org.apache.struts2.convention.annotation.Action;
import org.apache.struts2.convention.annotation.Result;
import org.hibernate.Session;

import com.opensymphony.xwork2.ActionSupport;

import br.com.struts.model.Agenda;
import br.com.struts.model.Clientes;
import br.com.struts.model.Profissional;
import br.com.struts.model.Servico;
import br.com.struts.model.AgendaDAO;
import br.com.struts.model.HibernateUtil;

public class AgendaAdicionaAction extends ActionSupport {

    private static final long serialVersionUID = 1L;

    // Campos do formulário
    private String data;
    private String hora;
    private Integer idClientes;
    private Integer idProfissional;
    private Integer idServico;
    private String status;

    // Listas para popular selects
    private List<Clientes> listaClientes;
    private List<Profissional> listaProfissionais;
    private List<Servico> listaServicos;

    // Getters e Setters
    public String getData() { return data; }
    public void setData(String data) { this.data = data; }

    public String getHora() { return hora; }
    public void setHora(String hora) { this.hora = hora; }

    public Integer getIdClientes() { return idClientes; }
    public void setIdClientes(Integer idClientes) { this.idClientes = idClientes; }

    public Integer getIdProfissional() { return idProfissional; }
    public void setIdProfissional(Integer idProfissional) { this.idProfissional = idProfissional; }

    public Integer getIdServico() { return idServico; }
    public void setIdServico(Integer idServico) { this.idServico = idServico; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public List<Clientes> getListaClientes() { return listaClientes; }
    public List<Profissional> getListaProfissionais() { return listaProfissionais; }
    public List<Servico> getListaServicos() { return listaServicos; }

    @Action(
        value = "agenda_adiciona",
        results = {
            @Result(name = "ok", location = "/agenda_sucesso.jsp"),
            @Result(name = "erro", location = "/agenda_adiciona.jsp")
        }
    )
    public String execute() {

        Session session = new HibernateUtil().getSession();
        try {
            session.beginTransaction();

            // Carrega listas para selects
            listaClientes = session.createQuery("from Clientes").list();
            listaProfissionais = session.createQuery("from Profissional").list();
            listaServicos = session.createQuery("from Servico").list();

            // Se os campos foram preenchidos, adiciona agenda
            if (data != null && hora != null && idClientes != null 
                    && idProfissional != null && idServico != null) {

                Agenda agenda = new Agenda();
                agenda.setData(data);
                agenda.setHora(hora);
                agenda.setStatus(status != null ? status : "ATIVO");

                Clientes c = (Clientes) session.get(Clientes.class, idClientes);
                Profissional p = (Profissional) session.get(Profissional.class, idProfissional);
                Servico s = (Servico) session.get(Servico.class, idServico);

                agenda.setClientes(c);
                agenda.setProfissional(p);
                agenda.setServico(s);

                AgendaDAO dao = new AgendaDAO(session);
                dao.adiciona(agenda);

                session.getTransaction().commit();
                return "ok";
            }

            session.getTransaction().commit();
            return "erro"; // exibe formulário vazio na primeira vez

        } catch (Exception e) {
            e.printStackTrace();
            session.getTransaction().rollback();
            return "erro";
        } finally {
            session.close();
        }
    }
}
