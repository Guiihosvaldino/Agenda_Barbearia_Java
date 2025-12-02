package br.com.struts.action;

import br.com.struts.model.Usuario;
import br.com.struts.model.UsuarioDAO;
import com.opensymphony.xwork2.ActionSupport;

public class LoginAction extends ActionSupport {

    private Usuario usuario;

    public String execute() {

        UsuarioDAO dao = new UsuarioDAO(null);

        if (dao.validarUsuario(usuario)) {
            return "ok";  // Vai para o menu
        } else {
            addActionError("Usuário ou senha incorretos.");
            return "erro"; // Volta para o login
        }
    }

    public Usuario getUsuario() {
        return usuario;
    }

    public void setUsuario(Usuario usuario) {
        this.usuario = usuario;
    }
}
