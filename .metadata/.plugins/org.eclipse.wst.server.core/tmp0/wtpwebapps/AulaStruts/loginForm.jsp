<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ taglib prefix="s" uri="/struts-tags" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="ISO-8859-1">
    <title>Login - AGT Barber</title>
    <link href="bootstrap/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background: linear-gradient(135deg, #0d47a1, #1976d2);
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            font-family: Arial, sans-serif;
        }

        .login-container {
            width: 400px;
            padding: 25px;
            background: #ffffff;
            border-radius: 12px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.2);
            animation: fadeIn 0.7s ease-in-out;
        }

        .login-header {
            text-align: center;
            margin-bottom: 20px;
        }

        .login-header h2 {
            font-weight: bold;
            color: #0d47a1;
        }

        .login-header img {
            width: 100px;
            margin-bottom: 10px;
        }

        .btn-primary {
            background-color: #0d47a1;
            border-color: #0d47a1;
        }

        .btn-primary:hover {
            background-color: #08306b;
            border-color: #08306b;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-15px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>

<body>

<form action="validaLogin" method="post">

    <div class="login-container">

        <div class="login-header">
            <!-- Se quiser colocar sua logo, substitua o caminho abaixo -->
            <!-- <img src="bootstrap/img/barbearia.png" alt="Logo"> -->
            <h2>AGT - Barber</h2>
        </div>

        <div class="form-group">
            <input type="text" name="usuario.nomeUsuario" 
                   class="form-control input-lg" 
                   placeholder="Usuário" required>
        </div>

        <div class="form-group">
            <input type="password" name="usuario.senha" 
                   class="form-control input-lg" 
                   placeholder="Senha" required>
        </div>

        <div class="form-group">
            <input type="submit" value="Entrar" 
                   class="btn btn-primary btn-lg btn-block">
        </div>

    </div>

</form>

</body>
</html>
