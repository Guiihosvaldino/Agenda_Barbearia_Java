<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ taglib prefix="s" uri="/struts-tags" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
<meta charset="ISO-8859-1">
<title>Cadastro de Serviço</title>
<style>
    body {
        font-family: Arial, sans-serif;
        margin: 20px;
        color: #333;
        background-color: #f7f9fc;
    }

    h3 {
        color: #007BFF;
        text-align: center;
    }

    table {
        border-collapse: collapse;
        width: 60%;
        margin: 20px auto;
        border: 2px solid #007BFF;
        border-radius: 8px;
        background-color: #fff;
    }

    td {
        padding: 10px 12px;
    }

    input[type="text"] {
        width: 100%;
        padding: 6px;
        font-size: 14px;
        border: 1px solid #007BFF;
        border-radius: 4px;
        box-sizing: border-box;
    }

    input[type="submit"], input[type="reset"] {
        padding: 6px 12px;
        font-size: 14px;
        cursor: pointer;
        border-radius: 4px;
        border: 1px solid #007BFF;
        background-color: #007BFF;
        color: white;
    }

    input[type="reset"] {
        background-color: #6c757d;
        border-color: #6c757d;
    }

    .actions {
        text-align: right;
    }

    a {
        display: block;
        text-align: center;
        margin-top: 20px;
        color: #007BFF;
        text-decoration: none;
    }

    a:hover {
        text-decoration: underline;
    }
</style>
</head>
<body>

<h3>Cadastro de Serviço</h3>
<hr>

<form action="adicionaServico" method="post">
    <table>
        <tr>
            <td>Nome do Serviço:</td>
            <td><input type="text" name="servico.nomeServico" maxlength="50" required></td>
        </tr>
        <tr>
            <td>Duração:</td>
            <td><input type="text" name="servico.duracao" maxlength="20" required></td>
        </tr>
        <tr>
            <td>Valor:</td>
            <td><input type="text" name="servico.valor" maxlength="10" required></td>
        </tr>
        <tr>
            <td colspan="2" class="actions">
                <input type="submit" value="Salvar">
                <input type="reset" value="Limpar">
            </td>
        </tr>
    </table>
</form>


</body>
</html>
