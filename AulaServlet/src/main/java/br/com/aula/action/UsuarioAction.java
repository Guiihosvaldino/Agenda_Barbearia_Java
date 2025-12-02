package br.com.aula.action;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import br.com.aula.model.Usuario;

public class UsuarioAction extends HttpServlet {
	private static final long serialVersionUID = 1L;

	@Override
	protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		Usuario usuario = new Usuario();
		usuario.setNome(req.getParameter("txtNome"));
		usuario.setSenha(req.getParameter("txtSenha"));
		
		if (usuario.getNome().equals("admin") && 
			usuario.getSenha().equals("jaburu")){
			
			resp.getWriter().print("Acesso liberado");
		} else {
			resp.getWriter().print("Acesso negado");
		}
		
	}

}
