package br.com.struts.model;

import java.util.List;
import org.hibernate.Session;

public class ServicoDAO {
    
    private Session session;
    
    public ServicoDAO(Session session) {
        this.session = session;
    }
    
    public void adiciona(Servico servico) {
        this.session.save(servico);
    }
    
    public void deleta(Servico servico) {
        this.session.delete(servico);
    }
    
    public void atualiza(Servico servico) {
        this.session.update(servico);
    }
    
    public Servico retorna(Integer idServico) {
        return (Servico) this.session.load(Servico.class, idServico);
    }
    
    @SuppressWarnings("unchecked")
    public List<Servico> listaServicos() {
        return this.session.createQuery("FROM Servico").list();
    }
}
