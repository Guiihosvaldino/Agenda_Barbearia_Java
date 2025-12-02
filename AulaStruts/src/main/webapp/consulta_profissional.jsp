<%@ taglib prefix="s" uri="/struts-tags" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
<meta charset="UTF-8">
<title>Consulta de Profissionais</title>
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
        max-width: 800px;
        margin: 40px auto;
        background: #fff;
        padding: 20px 30px;
        box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        border-radius: 8px;
    }

    h2 {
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
        padding: 10px;
        text-align: left;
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
    <h2>Lista de Profissionais</h2>

    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Nome</th>
                <th>Especialidade</th>
            </tr>
        </thead>
        <tbody>
            <s:iterator value="listaProfissionais">
                <tr>
                    <td><s:property value="idProfissional" /></td>
                    <td><s:property value="nome" /></td>
                    <td><s:property value="especialidade" /></td>
                </tr>
            </s:iterator>
        </tbody>
    </table>
</div>

</body>
</html>
