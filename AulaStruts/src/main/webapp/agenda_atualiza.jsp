<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ taglib prefix="s" uri="/struts-tags" %>

<%@ page import="br.com.struts.model.Agenda" %>
<%@ page import="br.com.struts.model.AgendaDAO" %>
<%@ page import="br.com.struts.model.Clientes" %>
<%@ page import="br.com.struts.model.ClientesDAO" %>
<%@ page import="br.com.struts.model.Profissional" %>
<%@ page import="br.com.struts.model.ProfissionalDAO" %>
<%@ page import="br.com.struts.model.Servico" %>
<%@ page import="br.com.struts.model.ServicoDAO" %>
<%@ page import="br.com.struts.model.HibernateUtil" %>
<%@ page import="org.hibernate.Session" %>
<%@ page import="java.util.List" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Atualiza Agenda</title>
</head>
<body>
<h3><font color="blue">Atualiza Agenda</font></h3>
<hr>

<%

	String idAgendaParam = request.getParameter("idAgenda");
	int idAgenda = 0;

	if (idAgendaParam != null && !idAgendaParam.isEmpty()) {
    try {
        idAgenda = Integer.parseInt(idAgendaParam);
    } catch (NumberFormatException e) {
        idAgenda = 0; 
    }
}

	Session sessionH = new HibernateUtil().getSession();
	sessionH.beginTransaction();

	AgendaDAO agendaDAO = new AgendaDAO(sessionH);
	Agenda agenda = agendaDAO.retorna(Integer.valueOf(idAgenda));




    ClientesDAO clientesDAO = new ClientesDAO(sessionH);
    ProfissionalDAO profissionalDAO = new ProfissionalDAO(sessionH);
    ServicoDAO servicoDAO = new ServicoDAO(sessionH);

    List<Clientes> listaClientes = clientesDAO.listaClientes();
    List<Profissional> listaProfissionais = profissionalDAO.listaProfissional();
    List<Servico> listaServicos = servicoDAO.listaServicos();
%>

<form action="agenda_atualiza" method="post">
    <input type="hidden" name="agenda.idAgenda" value="<%= agenda.getIdAgenda() %>">

    <td style="text-align: right;">
        <tr>
            <td>Cliente:</td>
            <td>
                <select name="agenda.clientes" required>
                    <option value="">Selecione o cliente</option>
                    <%
                        for (Clientes c : listaClientes) {
                        	String selected = (agenda.getClientes() != null && 
                                    c.getIdClientes().equals(agenda.getClientes().getIdClientes())) ? "selected" : "";

                    %>
                        <option value="<%= c.getIdClientes() %>" <%= selected %>><%= c.getNome() %></option>
                    <%
                        }
                    %>
                </select>
            </td>
        </tr>

        <tr>
            <td>Profissional:</td>
            <td>
                <select name="agenda.profissional" required>
                    <option value="">Selecione o profissional</option>
                    <%
                        for (Profissional p : listaProfissionais) {
                        	String selected = (agenda.getProfissional() != null &&
                                    p.getIdProfissional().equals(agenda.getProfissional().getIdProfissional())) ? "selected" : "";

                    %>
                        <option value="<%= p.getIdProfissional() %>" <%= selected %>><%= p.getNome() %></option>
                    <%
                        }
                    %>
                </select>
            </td>
        </tr>

        <tr>
            <td>Serviço:</td>
            <td>
                <select name="agenda.servico" required>
                    <option value="">Selecione o serviço</option>
                    <%
                        for (Servico s : listaServicos) {
                        	String selected = (agenda.getServico() != null && 
                                    s.getIdServico().equals(agenda.getServico().getIdServico())) ? "selected" : "";
                    %>
                        <option value="<%= s.getIdServico() %>" <%= selected %>><%= s.getNomeServico() %></option>
                    <%
                        }
                    %>
                </select>
            </td>
        </tr>

        <tr>
            <td>Data:</td>
            <td><input type="date" name="agenda.data" value="<%= agenda.getData() %>" required></td>
        </tr>

        <tr>
            <td>Hora:</td>
            <td><input type="time" name="agenda.hora" value="<%= agenda.getHora() %>" required></td>
        </tr>

        <tr>
            <td>Status:</td>
            <td>
                <select name="agenda.status" required>
                    <option value="PENDENTE" <%= "PENDENTE".equals(agenda.getStatus()) ? "selected" : "" %>>Pendente</option>
                    <option value="CONFIRMADO" <%= "CONFIRMADO".equals(agenda.getStatus()) ? "selected" : "" %>>Confirmado</option>
                    <option value="CANCELADO" <%= "CANCELADO".equals(agenda.getStatus()) ? "selected" : "" %>>Cancelado</option>
                </select>
            </td>
        </tr>

        <tr><td colspan="2">&nbsp;</td></tr>
        <tr>
            <td colspan="2" align="right">
                <input type="submit" value="Salvar">
                &nbsp;&nbsp;
                <input type="reset" value="Limpar">
            </td>
        </tr>
    </table>
</form>

<%
    sessionH.getTransaction().commit();
    sessionH.close();
%>

</body>
</html>
