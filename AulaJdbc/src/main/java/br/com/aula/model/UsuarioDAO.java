package br.com.aula.model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

public class UsuarioDAO {
	
	//Objeto de conexão
	private Connection cn;
	
	//Método construtor
	public UsuarioDAO() throws ClassNotFoundException, SQLException {
		cn = new ConnectionFactory().getConnection();
	}
	
	//Método adiciona
	public void adiciona(Usuario usuario) throws SQLException {
		String sql = "insert into Usuarios(nome, senha) values(?, ?)";
		PreparedStatement stmt = cn.prepareStatement(sql);
		stmt.setString(1, usuario.getNome());
		stmt.setString(2, usuario.getSenha());
		stmt.execute();
	}
}
