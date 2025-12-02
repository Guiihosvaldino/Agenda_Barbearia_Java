<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ taglib prefix="s" uri="/struts-tags" %>

<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="ISO-8859-1">
    <title>Consultar Clientes</title>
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

        h2 {
            color: #2c3e50;
            text-align: center;
            margin-bottom: 25px;
        }

        s\:form {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            margin-bottom: 30px;
            gap: 10px;
        }

        s\:textfield {
            flex: 1;
            min-width: 200px;
            padding: 8px;
            border-radius: 4px;
            border: 1px solid #ccc;
            font-size: 14px;
        }

        s\:submit {
            padding: 8px 20px;
            background-color: #3498db;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 14px;
        }

        s\:submit:hover {
            background-color: #2980b9;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 10px;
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
            s\:form {
                flex-direction: column;
                align-items: stretch;
            }

            s\:textfield, s\:submit {
                width: 100%;
            }
        }
    </style>
</head>
<body>
<div class="container">

    <h2>Consulta de Clientes</h2>

    <s:form action="cliente_busca" method="post">
        <s:textfield name="filtro" label="Buscar por nome ou telefone" size="30"/>
        <s:submit value="Pesquisar"/>
    </s:form>

    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Nome</th>
                <th>Data Nasc.</th>
                <th>Telefone</th>
            </tr>
        </thead>
        <tbody>
            <s:iterator value="lista">
                <tr>
                    <td><s:property value="idClientes" /></td>
                    <td><s:property value="nome" /></td>
                    <td><s:property value="dataNasc" /></td>
                    <td><s:property value="telefone" /></td>
                </tr>
            </s:iterator>
        </tbody>
    </table>

</div>
</body>
</html>
