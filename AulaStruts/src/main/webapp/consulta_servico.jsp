<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ taglib prefix="s" uri="/struts-tags" %>

<!DOCTYPE html>
<html lang="pt-BR">
<head>
<meta charset="ISO-8859-1">
<title>Consulta de Serviços</title>
<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #f4f6f8;
        margin: 0;
        padding: 0;
        color: #333;
    }

    .container {
        width: 90%;
        max-width: 900px;
        margin: 40px auto;
        background: #fff;
        padding: 20px 30px;
        box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        border-radius: 8px;
    }

    h3 {
        color: #2c3e50;
        text-align: center;
        margin-bottom: 15px;
    }

    table {
        width: 100%;
        border-collapse: collapse;
        margin-top: 15px;
    }

    th, td {
        text-align: left;
        padding: 10px;
        border-bottom: 1px solid #ddd;
    }

    th {
        background-color: #3498db;
        color: white;
    }

    tr:nth-child(even) {
        background-color: #f9f9f9;
    }

    tr:hover {
        background-color: #eaf2f8;
    }

    @media (max-width: 600px) {
        th, td {
            padding: 8px;
        }
    }
</style>
</head>
<body>

<div class="container">

    <h3>Serviços Cadastrados</h3>
    <hr>

    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Nome do Serviço</th>
                <th>Duração</th>
                <th>Valor</th>
            </tr>
        </thead>
        <tbody>
            <s:iterator value="listaServicos">
                <tr>
                    <td><s:property value="idServico" /></td>
                    <td><s:property value="nomeServico" /></td>
                    <td><s:property value="duracao" /></td>
                    <td><s:property value="valor" /></td>
                </tr>
            </s:iterator>
        </tbody>
    </table>

</div>

</body>
</html>
