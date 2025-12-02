package br.com.aula.action;

import java.io.IOException;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import br.com.aula.model.Usuario;
import br.com.aula.model.UsuarioDAO;

public class UsuarioAction extends HttpServlet {
	private static final long serialVersionUID = 1L;

	@Override
	protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		Usuario usuario = new Usuario();
		usuario.setNome(req.getParameter("txtNome"));
		usuario.setSenha(req.getParameter("txtSenha"));
		
		try {
			UsuarioDAO dao = new UsuarioDAO();
			dao.adiciona(usuario);
			resp.getWriter().print("Gravação com sucesso");
		} catch (ClassNotFoundException e) {
			resp.getWriter().print("Erro na classe JDBC " + e.getMessage());
		} catch (SQLException e) {
			resp.getWriter().print("Erro no SQL " + e.getMessage());
		}
		
	}

}
