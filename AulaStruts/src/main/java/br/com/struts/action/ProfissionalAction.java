package br.com.struts.action;

import org.apache.struts2.convention.annotation.Action;
import org.apache.struts2.convention.annotation.Result;
import org.hibernate.HibernateException;
import org.hibernate.Session;

import br.com.struts.model.HibernateUtil;
import br.com.struts.model.Profissional;
import br.com.struts.model.ProfissionalDAO;

import com.opensymphony.xwork2.ActionSupport;

public class ProfissionalAction extends ActionSupport {
	
	private static final long serialVersionUID = 716155646905825865L;
	
	public Profissional profissional = new Profissional();
	
	public Profissional getProfissional() { 
		return this.profissional;	
	}
	
	public void setProfissional(Profissional profissional) {
		this.profissional = profissional;
	}
	
	@Action(value="adicionaProfissional",
	        results={
	            @Result(name="ok", location="/msg_gravacao_ok.jsp"),
	            @Result(name="erro", location="/msg_gravacao_erro.jsp")
	        })
	public String adicionaProfissional() {
		
		String retorno = "";

		try {
			Session session = new HibernateUtil().getSession();
			session.beginTransaction();
		
			ProfissionalDAO dao = new ProfissionalDAO(session);
			dao.adiciona(profissional);
		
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
