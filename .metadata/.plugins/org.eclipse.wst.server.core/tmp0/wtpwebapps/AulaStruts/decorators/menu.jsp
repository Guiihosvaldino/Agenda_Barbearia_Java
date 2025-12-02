<%@ taglib prefix="decorator" uri="http://www.opensymphony.com/sitemesh/decorator" %>

<head>
  <meta charset="utf-8">
  <meta http-equiv="X-UA-Compatible" content="IE=edge">
  <meta name="viewport" content="width=device-width, initial-scale=1">

  <title>.:: AGT - Barber ::.</title>
  <link rel="shortcut icon" href="bootstrap/img/sgv_icon.gif">

  <script src="bootstrap/js/jquery.min.js"></script>
  <script src="bootstrap/js/bootstrap.min.js"></script>

  <link href="bootstrap/css/bootstrap.min.css" rel="stylesheet">
  <link href="bootstrap/css/bootstrap-theme.min.css" rel="stylesheet">

  <!-- ESTILO PERSONALIZADO EM AZUL -->
  <style>
    /* cor principal da navbar */
    .navbar-custom {
      background-color: #0d6efd; /* azul bootstrap */
      border-color: #0a58ca;
    }

    /* cor do texto */
    .navbar-custom .navbar-nav > li > a {
      color: #fff !important;
      font-weight: 500;
    }

    /* hover links */
    .navbar-custom .navbar-nav > li > a:hover,
    .navbar-custom .navbar-nav > .open > a {
      background-color: #0a58ca !important;
      color: #fff !important;
    }

    /* dropdown */
    .navbar-custom .dropdown-menu {
      background-color: #0d6efd;
      border-color: #0a58ca;
    }

    .navbar-custom .dropdown-menu > li > a {
      color: white !important;
    }

    .navbar-custom .dropdown-menu > li > a:hover {
      background-color: #0a58ca !important;
      color: #fff !important;
    }

    /* ícone do menu mobile */
    .navbar-custom .icon-bar {
      background-color: #fff;
    }
  </style>

  <decorator:head />
</head>

<body role="document">

  <div class="navbar navbar-custom" role="navigation">
    <div class="container">

      <img src="bootstrap/img/barbearia.png" align="left">

      <div class="navbar-header">
        <button type="button" class="navbar-toggle collapsed" data-toggle="collapse" data-target=".navbar-collapse">
          <span class="sr-only">Toggle navigation</span>
          <span class="icon-bar"></span>
          <span class="icon-bar"></span>
          <span class="icon-bar"></span>
        </button>
      </div>

      <div class="navbar-collapse collapse">

        <ul class="nav navbar-nav">

          <li><a href="index.jsp">Home</a></li>

          <li class="dropdown">
            <a href="#" class="dropdown-toggle" data-toggle="dropdown">Consultas <span class="caret"></span></a>
            <ul class="dropdown-menu" role="menu">
              <li><a href="clientes_consulta.jsp">Clientes</a></li>
              <li><a href="consulta_servico">Serviços</a></li>
              <li><a href="consulta_profissional">Profissionais</a></li>
            </ul>
          </li>

          <li class="dropdown">
            <a href="#" class="dropdown-toggle" data-toggle="dropdown">Cadastros <span class="caret"></span></a>
            <ul class="dropdown-menu" role="menu">
              <li><a href="cliente_adiciona.jsp">Cliente</a></li>
              <li><a href="adicionaProfissional.jsp">Profissional</a></li>
              <li><a href="adicionaServico.jsp">Serviços</a></li>
            </ul>
          </li>
         
          

          <li><a href="consulta_agenda">Agenda</a></li>
          <li><a href="agenda_adiciona">Adicionar Horario</a></li>

          <li><a href="login_off.jsp"><i class="glyphicon glyphicon-user"></i> Sair</a></li>

        </ul>
      </div>
    </div>
  </div>

  <div class="container theme-showcase" role="main">
    <div id="content">
      <decorator:body />
    </div>
  </div>
</body>
</html>
