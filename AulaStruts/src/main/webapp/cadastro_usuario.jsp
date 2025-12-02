<%@ taglib prefix="s" uri="/struts-tags" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Cadastrar Usuário</title>
    <link rel="stylesheet" href="bootstrap/css/bootstrap.min.css">
</head>

<body>

<div class="container">
    <h2 class="text-center">Cadastro de Usuário</h2>
    <br>

    <s:actionmessage cssClass="alert alert-success"/>
    <s:actionerror cssClass="alert alert-danger"/>

    <s:form action="salvarUsuario" cssClass="form-horizontal">

        <div class="form-group">
            <label class="col-sm-2 control-label">Nome do Usuário</label>
            <div class="col-sm-4">
                <s:textfield name="usuario.nomeUsuario" cssClass="form-control" placeholder="Digite o nome"/>
            </div>
        </div>

        <div class="form-group">
            <label class="col-sm-2 control-label">Senha</label>
            <div class="col-sm-4">
                <s:password name="usuario.senha" cssClass="form-control" placeholder="Digite a senha"/>
            </div>
        </div>

        <div class="form-group">
            <div class="col-sm-offset-2 col-sm-4">
                <s:submit value="Cadastrar" cssClass="btn btn-primary"/>
            </div>
        </div>

    </s:form>
</div>

</body>
</html>
