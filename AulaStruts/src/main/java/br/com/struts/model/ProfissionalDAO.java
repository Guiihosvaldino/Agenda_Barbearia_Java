package br.com.struts.model;

import java.util.List;

import org.hibernate.Criteria;
import org.hibernate.Session;
import org.hibernate.criterion.Restrictions;

public class ProfissionalDAO {
	
private Session session;
	
	public ProfissionalDAO(Session session){
		this.session = session;
	}
	
	public void adiciona(Profissional profissional){
		this.session.save(profissional);
	}
	
	public void deleta(Profissional profissional){
		this.session.delete(profissional);
	}
	
	public void atualiza(Profissional profissional){
		this.session.update(profissional);
	}
	
	public Profissional retorna(Integer idProfissional){
		return (Profissional) this.session.load(Profissional.class, idProfissional);
	}
	
	@SuppressWarnings("unchecked")
	public List <Profissional> listaProfissional() {
		return this.session.createQuery("FROM Profissional").list();
	}
	
	@SuppressWarnings("unchecked")
	public List <Profissional> validaLogin(String nomeProfissional, String senha) {
		Criteria crit = session.createCriteria(Profissional.class); 
		crit.add(Restrictions.eq("nomeProfissional",nomeProfissional));
		crit.add(Restrictions.eq("senha",senha));
		List<Profissional> results = crit.list(); 
		return results;
	}

	@SuppressWarnings("unchecked")
	public List<Profissional> listarProfissionais() {
	    return this.session.createQuery("FROM Profissional").list();
	}

	public void excluir(Integer idProfissional) {
	    Profissional p = (Profissional) session.get(Profissional.class, idProfissional);
	    if (p != null) {
	        session.delete(p);
	    }
	}


}


