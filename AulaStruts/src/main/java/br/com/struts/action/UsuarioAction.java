package br.com.struts.action;

import org.apache.struts2.convention.annotation.Action;
import org.apache.struts2.convention.annotation.Result;

import com.opensymphony.xwork2.ActionSupport;

import br.com.struts.model.Usuario;
import br.com.struts.model.UsuarioDAO;
import br.com.struts.model.HibernateUtil;

import org.hibernate.Session;
import org.hibernate.SessionFactory;

public class UsuarioAction extends ActionSupport {

    private static final long serialVersionUID = 1L;

    private Usuario usuario;

    @Action(
        value = "salvarUsuario",
        results = {
            @Result(name = "success", location = "/cadastro_usuario.jsp"),
            @Result(name = "error", location = "/cadastro_usuario.jsp")
        }
    )
    public String salvar() {

        SessionFactory sf = null;
        Session session = null;

        try {
            // obtém a SessionFactory via HibernateUtil (ver exemplo abaixo)
        	Session session1 = new HibernateUtil().getSession();
        	//Session session = HibernateUtil.getSession();

            session1 = sf.openSession();

            UsuarioDAO dao = new UsuarioDAO(session1);
            dao.salvar(usuario);

            addActionMessage("Usuário cadastrado com sucesso!");
            return SUCCESS;

        } catch (Exception e) {
            // logue o erro (substitua por seu logger se tiver)
            e.printStackTrace();
            addActionError("Erro ao cadastrar usuário: " + e.getMessage());
            return ERROR;
        } finally {
            if (session != null && session.isOpen()) {
                session.close();
            }
        }
    }

    // getters / setters
    public Usuario getUsuario() {
        return usuario;
    }
    public void setUsuario(Usuario usuario) {
        this.usuario = usuario;
    }
}
