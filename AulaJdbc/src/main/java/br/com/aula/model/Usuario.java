package br.com.aula.model;

public class Usuario {
	//Atributos
	private long idUsuario;
	private String nome;
	private String senha;
	//Método Construtor
	public Usuario() {
		
	}
	//Gets e Sets
	public long getIdUsuario() {
		return idUsuario;
	}
	public void setIdUsuario(long idUsuario) {
		this.idUsuario = idUsuario;
	}
	public String getNome() {
		return nome;
	}
	public void setNome(String nome) {
		this.nome = nome;
	}
	public String getSenha() {
		return senha;
	}
	public void setSenha(String senha) {
		this.senha = senha;
	}
	
}
