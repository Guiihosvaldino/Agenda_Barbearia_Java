<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ taglib prefix="s" uri="/struts-tags" %>
<%@ page import="br.com.struts.model.Agenda" %>
<%@ page import="br.com.struts.model.ServicoDAO" %>
<%@ page import="br.com.struts.model.AgendaDAO" %>
<%@ page import="br.com.struts.model.HibernateUtil" %>
<%@ page import="org.hibernate.Session" %>
<%@ page import="java.util.List" %>

<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Atualiza Agenda</title>
</head>
<body>
    <h3><font color="blue">Atualiza Agenda</font></h3>
    <hr>

    <%
        // --- Obtém o ID da agenda a partir do parâmetro da requisição ---
        Integer idAgenda = 0;
        if (request.getParameter("idAgenda") != null) {
            try {
                idAgenda = Integer.parseInt(request.getParameter("idAgenda"));
            } catch (NumberFormatException e) {
                idAgenda = 0;
            }
        }

        
        Session sessionH = new HibernateUtil().getSession();
        sessionH.beginTransaction();

        
        AgendaDAO daoAgenda = new AgendaDAO(sessionH);
        Agenda agenda = daoAgenda.retorna(idAgenda);

        
        String idAgendaStr = String.valueOf(agenda.getIdAgenda());
        String idCliente = (agenda.getClientes() != null) ? String.valueOf(agenda.getClientes().getIdClientes()) : "";
        String idProfissional = (agenda.getProfissional() != null) ? String.valueOf(agenda.getProfissional().getIdProfissional()) : "";
        String idServico = (agenda.getServico() != null) ? String.valueOf(agenda.getServico().getIdServico()) : "";
        String data = agenda.getData();
        String hora = agenda.getHora();
        String status = agenda.getStatus();

        sessionH.getTransaction().commit();
        sessionH.close();
    %>

    <form action="atualizaAgenda" method="post">
        <input type="hidden" name="agenda.idAgenda" value="<%= idAgendaStr %>">

        <table style="border-collapse: collapse; padding: 5px;">
            <tr>
                <td>Cliente:</td>
                <td><input type="text" name="agenda.idCliente" value="<%= idCliente %>"></td>
            </tr>
            <tr>
                <td>Profissional:</td>
                <td><input type="text" name="agenda.idProfissional" value="<%= idProfissional %>"></td>
            </tr>
            <tr>
                <td>Serviço:</td>
                <td><input type="text" name="agenda.idServico" value="<%= idServico %>"></td>
            </tr>
            <tr>
                <td>Data:</td>
                <td><input type="text" name="agenda.data" value="<%= data %>"></td>
            </tr>
            <tr>
                <td>Hora:</td>
                <td><input type="text" name="agenda.hora" value="<%= hora %>"></td>
            </tr>
            <tr>
                <td>Status:</td>
                <td><input type="text" name="agenda.status" value="<%= status %>"></td>
            </tr>
            <tr>
                <td colspan="2" align="right">
                    <input type="submit" value="Salvar">
                    &nbsp;&nbsp;
                    <input type="reset" value="Limpar">
                </td>
            </tr>
        </table>
    </form>
</body>
</html>
