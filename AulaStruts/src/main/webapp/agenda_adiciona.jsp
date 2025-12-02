<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page import="br.com.struts.model.Clientes" %>
<%@ page import="br.com.struts.model.Profissional" %>
<%@ page import="br.com.struts.model.Servico" %>
<%@ page import="br.com.struts.model.HibernateUtil" %>
<%@ page import="br.com.struts.model.ClientesDAO" %>
<%@ page import="br.com.struts.model.ProfissionalDAO" %>
<%@ page import="br.com.struts.model.ServicoDAO" %>
<%@ page import="org.hibernate.Session" %>
<%@ page import="java.util.List" %>

<!DOCTYPE html>
<html lang="pt-BR">
<head>
<meta charset="ISO-8859-1">
<title>Adicionar Agenda</title>
<style>  
    body { font-family: Arial, sans-serif; }
    .form-container { width: 450px; margin: 20px auto; }
    h3 { color: blue; text-align: center; }
    .form-row { margin-bottom: 12px; display: flex; flex-direction: column; }
    label { font-weight: bold; margin-bottom: 5px; }
    input[type="text"], input[type="date"], input[type="time"], select { padding: 6px; font-size: 14px; }
    .actions { text-align: right; margin-top: 15px; }
    .actions input { padding: 6px 10px; cursor: pointer; margin-left: 5px; }
</style>
</head>
<body>

<h3>Adicionar Agenda</h3>
<hr>

<%
    Session sessionH = new HibernateUtil().getSession();
    sessionH.beginTransaction();

    ClientesDAO clientesDAO = new ClientesDAO(sessionH);
    List<Clientes> clientes = clientesDAO.listaClientes();

    ProfissionalDAO profissionalDAO = new ProfissionalDAO(sessionH);
    List<Profissional> profissionais = profissionalDAO.listaProfissional();

    ServicoDAO servicoDAO = new ServicoDAO(sessionH);
    List<Servico> servicos = servicoDAO.listaServicos();

    sessionH.getTransaction().commit();
    sessionH.close();
%>

<!-- CORREÇÃO: action deve ser agenda_adiciona (nome da sua Action) -->
<form action="agenda_adiciona" method="post" class="form-container">

    <div class="form-row">
        <label>Cliente:</label>
        <!-- CORREÇÃO: idCliente (sem S) -->
        <select name="idClientes" required>
            <option value="">Selecione o cliente</option>
            <%
                for (Clientes c : clientes) {
            %>
                <option value="<%= c.getIdClientes() %>"><%= c.getNome() %></option>
            <%
                }
            %>
        </select>
    </div>

    <div class="form-row">
        <label>Profissional:</label>
        <select name="idProfissional" required>
            <option value="">Selecione o profissional</option>
            <%
                for (Profissional p : profissionais) {
            %>
                <option value="<%= p.getIdProfissional() %>"><%= p.getNome() %></option>
            <%
                }
            %>
        </select>
    </div>

    <div class="form-row">
        <label>Serviço:</label>
        <select name="idServico" required>
            <option value="">Selecione o serviço</option>
            <%
                for (Servico s : servicos) {
            %>
                <option value="<%= s.getIdServico() %>"><%= s.getNomeServico() %></option>
            <%
                }
            %>
        </select>
    </div>

    <div class="form-row">
        <label>Data:</label>
        <!-- CORREÇÃO: name="data" -->
        <input type="date" name="data" required>
    </div>

    <div class="form-row">
        <label>Hora:</label>
        <!-- CORREÇÃO: name="hora" -->
        <input type="time" name="hora" required>
    </div>

    <div class="form-row">
        <label>Status:</label>
        <!-- CORREÇÃO: name="status" deve existir na Action -->
        <select name="status" required>
            <option value="PENDENTE">Pendente</option>
            <option value="CONFIRMADO">Confirmado</option>
            <option value="CANCELADO">Cancelado</option>
        </select>
    </div>

    <div class="actions">
        <input type="submit" value="Salvar">
        <input type="reset" value="Limpar">
        <a href="agenda_consulta"><input type="button" value="Voltar para Agenda"></a>
    </div>

</form>
</body>
</html>
