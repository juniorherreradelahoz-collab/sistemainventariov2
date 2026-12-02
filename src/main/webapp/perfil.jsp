<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.mycompany.sistema_inventario.Usuario"%>

<%
    Usuario u =
        (Usuario) session.getAttribute("usuario");

    if(u == null){
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>

    <meta charset="UTF-8">

    <title>Mi Perfil</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

</head>

<body class="bg-light">

<div class="container mt-5">

    <div class="row justify-content-center">

        <div class="col-md-6">

            <div class="card shadow">

                <div class="card-header bg-success text-white">

                    <h4 class="mb-0">
                        Mi Perfil
                    </h4>

                </div>

                <div class="card-body">

                    <p>
                        <strong>Nombre:</strong>
                        <%= u.getNombre() %>
                    </p>

                    <p>
                        <strong>Usuario:</strong>
                        <%= u.getUsuario() %>
                    </p>

                    <p>
                        <strong>Correo:</strong>
                        <%= u.getCorreo() %>
                    </p>

                    <p>
                        <strong>Rol:</strong>
                        <%= u.getRol() %>
                    </p>

                    <p>
                        <strong>Estado:</strong>

                        <%= (u.getEstado() == 1)
                                ? "Activo"
                                : "Inactivo" %>

                    </p>

                </div>

                <div class="card-footer text-center">

                    <a href="index.jsp"
                       class="btn btn-success">

                        Volver al Dashboard

                    </a>

                </div>

            </div>

        </div>

    </div>

</div>

</body>
</html>