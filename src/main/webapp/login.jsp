<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="es">
<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Login - COMSES</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

    <style>

        body{
            background:#f3f6f8;
        }

        .contenedor-login{
            min-height:100vh;
        }

        .card-login{
            border:none;
            border-radius:20px;
            overflow:hidden;
            box-shadow:0 0 25px rgba(0,0,0,.10);
        }

        .imagen-login{
            width:100%;
            height:100%;
            object-fit:cover;
        }

        .panel-login{
            padding:50px;
        }

        .titulo{
            color:#198754;
            font-weight:bold;
        }

        .btn-login{
            background:#198754;
            border:none;
        }

        .btn-login:hover{
            background:#157347;
        }

    </style>

</head>
<script>

window.onload = function() {

    if(localStorage.getItem("usuario")) {

        document.getElementById("usuario").value =
                localStorage.getItem("usuario");

        document.getElementById("clave").value =
                localStorage.getItem("clave");

        document.getElementById("recordar").checked = true;
    }

};

document.querySelector("form").addEventListener("submit", function() {

    if(document.getElementById("recordar").checked){

        localStorage.setItem(
            "usuario",
            document.getElementById("usuario").value
        );

        localStorage.setItem(
            "clave",
            document.getElementById("clave").value
        );

    } else {

        localStorage.removeItem("usuario");
        localStorage.removeItem("clave");

    }

});

</script>
<script>

window.addEventListener('load', function(){

    const mensaje = document.getElementById('mensajeError');

    if(mensaje){

        setTimeout(function(){

            mensaje.style.opacity = "0";

            setTimeout(function(){
                mensaje.remove();
            }, 500);

        }, 3000);

    }

});

</script>

<body>

<div class="container contenedor-login d-flex align-items-center justify-content-center">

    <div class="col-lg-10">

        <div class="card card-login">

            <div class="row g-0">

                <!-- IMAGEN -->

                <div class="col-md-7 d-none d-md-block">

                    <img src="img/comses-login.png"
                         class="imagen-login"
                         alt="COMSES">

                </div>

                <!-- FORMULARIO -->

                <div class="col-md-5">

                    <div class="panel-login">

                        <div class="text-center mb-4">

                            <i class="fa-solid fa-user-lock fa-3x text-success"></i>

                            <h2 class="titulo mt-3">
    Iniciar Sesión
</h2>

                            <p class="text-muted">
                                Sistema de Inventarios
                            </p>
<p class="text-muted">
    Ingrese sus credenciales para acceder al sistema
</p>

</div>

<%
    if(request.getAttribute("mensaje") != null){
%>

<div id="mensajeError"
     class="alert alert-danger"
     style="transition: opacity .5s ease;">
    <%= request.getAttribute("mensaje") %>
</div>


<%
    }
%>

                        <form action="Controlador" method="post">

                            <input type="hidden"
                                   name="accion"
                                   value="login">

                            <div class="mb-3">

                                <label class="form-label">
                                    Usuario
                                </label>

                                <input type="text"
       id="usuario"
       name="usuario"
       class="form-control"
       required>

                            </div>

                            <div class="mb-4">

                                <label class="form-label">
    Contraseña
</label>

<input type="password"
       id="clave"
       name="clave"
       class="form-control"
       required>

                            </div>
<div class="form-check mb-3">

    <input class="form-check-input"
           type="checkbox"
           id="recordar">

    <label class="form-check-label"
           for="recordar">

        Recordar credenciales

    </label>

</div>
                            <button type="submit"
                                    class="btn btn-success w-100 btn-login">

                                Iniciar Sesión

  