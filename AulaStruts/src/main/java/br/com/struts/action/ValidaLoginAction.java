package br.com.struts.action;

import org.apache.struts2.convention.annotation.Action;
import org.apache.struts2.convention.annotation.Result;
import org.hibernate.Session;

import com.opensymphony.xwork2.ActionSupport;

import br.com.struts.model.Usuario;
import br.com.struts.model.UsuarioDAO;
import br.com.struts.model.HibernateUtil;

public class ValidaLoginAction extends ActionSupport {

    private static final long serialVersionUID = 1L;

    public Usuario usuario = new Usuario();

    public Usuario getUsuario() { return usuario; }
    public void setUsuario(Usuario usuario) { this.usuario = usuario; }

    @Action(
        value = "validaLogin",
        results = {
        		@Result(name = "ok", type="redirect", location = "index.jsp"),
            @Result(name = "erro", location = "/login.jsp")
        }
    )
    public String execute() {

        Session session = new HibernateUtil().getSession();
        session.beginTransaction();

        UsuarioDAO dao = new UsuarioDAO(session);

        Usuario u = dao.validaLogin(usuario.getNomeUsuario(), usuario.getSenha());

        session.getTransaction().commit();
        session.close();

        if (u != null) {
            return "ok";
        } else {
            addActionError("Usuário ou senha incorretos.");
            return "erro";
        }
    }
}
