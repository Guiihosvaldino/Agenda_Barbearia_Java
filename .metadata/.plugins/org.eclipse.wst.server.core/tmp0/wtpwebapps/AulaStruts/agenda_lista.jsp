<%@ taglib prefix="s" uri="/struts-tags" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Agendamentos</title>
</head>
<body>

<h2>Agendamentos Registrados</h2>

<table border="1" cellpadding="8">
<tr>
    <th>ID</th>
    <th>Data</th>
    <th>Hora</th>
    <th>Status</th>
    <th>Cliente</th>
    <th>Profissional</th>
    <th>Serviço</th>
</tr>

<s:iterator value="listaAgenda">
<tr>
    <td><s:property value="idAgenda" /></td>
    <td><s:property value="data" /></td>
    <td><s:property value="hora" /></td>
    <td><s:property value="status" /></td>
    <td><s:property value="clientes.nome" /></td>
    <td><s:property value="profissional.nome" /></td>
    <td><s:property value="servico.nome" /></td>
</tr>
</s:iterator>

</table>

</body>
</html>
