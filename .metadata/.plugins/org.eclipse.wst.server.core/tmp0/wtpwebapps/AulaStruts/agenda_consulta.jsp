<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ taglib prefix="s" uri="/struts-tags" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Consulta Agenda</title>
    <link href="bootstrap/css/bootstrap.min.css" rel="stylesheet">
    <link href="bootstrap/css/bootstrap-theme.min.css" rel="stylesheet">

    <style>
        body {
            background-color: #f5f5f5;
        }
        .container {
            margin-top: 30px;
        }
        h3.text-primary {
            border-left: 5px solid #337ab7;
            padding-left: 10px;
            color: #337ab7;
        }
        table.table {
            background-color: #fff;
        }
        table.table th {
            background-color: #337ab7;
            color: #fff;
            text-align: center;
        }
        table.table td {
            vertical-align: middle;
        }
        table.table-bordered {
            border: 2px solid #337ab7;
        }
        a {
            color: #337ab7;
            text-decoration: none;
        }
        a:hover {
            text-decoration: underline;
        }
    </style>

    <script type="text/javascript">
        function confirmaExclusao() {
            return confirm("O registro selecionado será excluído!");
        }    
    </script>
</head>
<body>
    <div class="container">
        <h3 class="text-primary">Consulta de Agendamentos</h3>
        <hr>

        <table class="table table-condensed table-bordered table-striped">
            <thead>
                <tr>
                    <th>#</th>
                    <th>Cliente</th>
                    <th>Profissional</th>
                    <th>Serviço</th>
                    <th>Data</th>
                    <th>Hora</th>
                    <th>Status</th>
                    <th>Ações</th>
                </tr>
            </thead>
            <tbody>
                <s:iterator value="listaAgenda" var="agenda">
                    <tr>
                        <td><s:property value="#agenda.idAgenda" /></td>
                        <td><s:property value="#agenda.clientes.nome" /></td>
                        <td><s:property value="#agenda.profissional.nome" /></td>
                        <td><s:property value="#agenda.servico.nomeServico" /></td>
                        <td><s:property value="#agenda.data" /></td>
                        <td><s:property value="#agenda.hora" /></td>
                        <td><s:property value="#agenda.status" /></td>
                        <td>
                           
                            &nbsp;|&nbsp;
                            <s:url id="removeUrl" action="removeAgenda">
                                <s:param name="agenda.idAgenda" value="#agenda.idAgenda"/>
                            </s:url>
                            <a href="<s:property value='#removeUrl'/>" onclick="return confirmaExclusao();">Remover</a>
                        </td>
                    </tr>
                </s:iterator>
            </tbody>
        </table>
    </div>

    <script src="bootstrap/js/jquery.min.js"></script>
    <script src="bootstrap/js/bootstrap.min.js"></script>
</body>
</html>
