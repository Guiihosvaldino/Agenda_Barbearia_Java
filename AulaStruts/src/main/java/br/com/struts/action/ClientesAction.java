package br.com.struts.action;

import org.apache.struts2.convention.annotation.Action;
import org.apache.struts2.convention.annotation.Result;

import com.opensymphony.xwork2.ActionSupport;

import br.com.struts.model.Clientes;
import br.com.struts.model.ClientesDAO;
import br.com.struts.model.HibernateUtil;

import org.hibernate.Session;

public class ClientesAction extends ActionSupport {

	private static final long serialVersionUID = -3304732235082927660L;

	private Clientes cliente = new Clientes();

	public Clientes getCliente() {
		return cliente;
	}

	public void setCliente(Clientes cliente) {
		this.cliente = cliente;
	}

	@Action(value = "cliente_adiciona", results = { @Result(name = "OK", location = "/msg_gravacao_ok.jsp"),
			@Result(name = "ERRO", location = "/msg_gravacao_erro.jsp")

	})
	public String execute() {

		String retorno = "";

		Session session = new HibernateUtil().getSession();
		session.beginTransaction();

		try {
			ClientesDAO dao = new ClientesDAO(session);
			dao.adiciona(cliente);
			session.getTransaction().commit();
			retorno = "OK";
		} catch (Exception e) {
			session.getTransaction().rollback();
			retorno = "ERRO";
			e.printStackTrace();
		} finally {
			session.close();
		}

		return retorno;
	}
}
