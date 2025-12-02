package br.com.struts.model;

import javax.persistence.Column;
import javax.persistence.Table;
import javax.persistence.SequenceGenerator;
import javax.persistence.GeneratedValue;
import javax.persistence.Entity;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.ManyToOne;

@Entity
@Table(name="Agenda")
@SequenceGenerator(name="seq_Agenda", sequenceName="seq_Agenda", allocationSize=1)
public class Agenda {
    
    @Id
    @GeneratedValue(generator="seq_Agenda", strategy=GenerationType.AUTO)
    private Integer idAgenda;

    @Column(length=8)
    private String data;
    
    @Column(length=4)
    private String hora;
    
    @Column(length=10)
    private String status;
    
    @ManyToOne
    @JoinColumn(name="idClientes", referencedColumnName="idClientes")
    private Clientes clientes;
    
    @ManyToOne
    @JoinColumn(name="idProfissional", referencedColumnName="idProfissional")
    private Profissional profissional;
    
    @ManyToOne
    @JoinColumn(name="idServico", referencedColumnName="idServico")
    private Servico servico;

	public Integer getIdAgenda() {
		return idAgenda;
	}

	public void setIdAgenda(Integer idAgenda) {
		this.idAgenda = idAgenda;
	}

	public String getData() {
		return data;
	}

	public void setData(String data) {
		this.data = data;
	}

	public String getHora() {
		return hora;
	}

	public void setHora(String hora) {
		this.hora = hora;
	}

	public String getStatus() {
		return status;
	}

	public void setStatus(String status) {
		this.status = status;
	}

	public Clientes getClientes() {
		return clientes;
	}

	public void setClientes(Clientes clientes) {
		this.clientes = clientes;
	}

	public Profissional getProfissional() {
		return profissional;
	}

	public void setProfissional(Profissional profissional) {
		this.profissional = profissional;
	}

	public Servico getServico() {
		return servico;
	}

	public void setServico(Servico servico) {
		this.servico = servico;
	}
	


}
