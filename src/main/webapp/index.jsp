<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <title>Panel de Módulos - Sistema de Inventarios</title>
  <meta name="viewport" content="width=device-width, initial-scale=1.0">

  <link rel="stylesheet"
        href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

  <style>

    :root {
      --verde: #2ecc71;
      --verde-oscuro: #27ae60;
      --texto: #333;
      --fondo: #ffffff;
      --borde: #dddddd;
    }

    * {
      box-sizing: border-box;
      margin: 0;
      padding: 0;
      font-family: "Segoe UI", sans-serif;
    }

    body {
      background-color: var(--fondo);
      color: var(--texto);
      min-height: 100vh;
      display: flex;
      flex-direction: column;
    }

    header {
      padding: 20px 40px;
      border-bottom: 1px solid var(--borde);
      display: flex;
      justify-content: space-between;
      align-items: center;
    }
.logo {
    font-size: 1.4rem;
    font-weight: bold;
    color: var(--verde);
}

nav {
    display: flex;
    gap: 25px;
}

nav a {
    text-decoration: none;
    color: var(--texto);
    font-weight: 600;
    transition: color 0.2s ease;
}

nav a:hover {
    color: var(--verde);
}

.usuario {
    display: flex;
    align-items: center;
    gap: 15px;
}

.logout {
    color: #e74c3c;
    text-decoration: none;
    font-weight: 600;
}

.logout:hover {
    text-decoration: underline;
}
.perfil {
    background-color: #f4f4f4;
    padding: 8px 15px;
    border-radius: 999px;
    font-weight: 600;
    border: 1px solid var(--borde);
    text-decoration: none;
    color: var(--texto);
}

.perfil:hover {
    color: var(--verde);
}
.menu-usuario {
    position: relative;
    display: inline-block;
}

.perfil-btn {
    background-color: #f4f4f4;
    border: 1px solid var(--borde);
    border-radius: 999px;
    padding: 8px 15px;
    cursor: pointer;
    font-weight: 600;
    color: var(--texto);
    transition: all 0.2s ease;
}
.perfil-btn:hover {
    background-color: var(--verde);
    color: white;
}
.submenu {
    display: none;
    position: absolute;
    right: 0;
    top: 100%;

    margin-top: 0;

    background: white;
    min-width: 180px;

    border: 1px solid var(--borde);
    border-radius: 10px;

    box-shadow: 0 4px 12px rgba(0,0,0,0.12);

    overflow: hidden;
    z-index: 1000;
}

.submenu a {
    display: block;
    padding: 12px 15px;
    text-decoration: none;
    color: var(--texto);
}

.submenu a:hover {
    background-color: #f5f5f5;
}

.menu-usuario:hover .submenu {
    display: block;
}
    main {
      flex: 1;
      padding: 30px 40px;
    }

    .titulo-seccion h2 {
      font-size: 1.4rem;
      margin-bottom: 5px;
    }

    .grid-modulos {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
    gap: 25px;
    margin-top: 25px;
}

    .modulo-card {
    background-color: #fff;
    border: 1px solid var(--borde);
    border-radius: 14px;
    padding: 25px;
    min-height: 320px;

    display: flex;
    flex-direction: column;
    justify-content: space-between;

    box-shadow: 0 4px 10px rgba(0,0,0,0.05);

    transition: transform 0.15s ease,
                box-shadow 0.15s ease;
}

.modulo-card:hover {
    transform: translateY(-4px);
    box-shadow: 0 10px 20px rgba(0,0,0,0.10);
}


    .modulo-icono {
      font-size: 2.8rem;
      color: var(--verde);
      margin-bottom: 15px;
    }

    .modulo-titulo {
      font-size: 1.2rem;
      font-weight: 600;
      margin-bottom: 6px;
    }

    .modulo-rol {
      font-size: 0.85rem;
      color: #777;
      margin-bottom: 15px;
    }

    .modulo-descripcion {
      font-size: 0.95rem;
      color: #555;
      margin-bottom: 20px;
    }

    .modulo-boton {
      display: inline-flex;
      justify-content: center;
      width: 100%;
      padding: 14px;
      background: var(--verde);
      color: white;
      text-decoration: none;
      border-radius: 999px;
      font-weight: 600;
    }

    .modulo-boton:hover {
      background: var(--verde-oscuro);
    }

    footer {
      padding: 15px 40px;
      border-top: 1px solid var(--borde);
      color: #777;
      text-align: right;
    }

  </style>
</head>

<body>

<header>

    <div class="logo">
        COMSES
    </div>

    <nav>

        <a href="index.jsp">
            Dashboard
        </a>

        <a href="Controlador?accion=listarProducto">
            Productos
        </a>

        <a href="Controlador?accion=listarCategoria">
            Categorías
        </a>

    </nav>

    <div class="usuario">

    <div class="menu-usuario">

        <button class="perfil-btn">
            👤 Administrador ▼
        </button>

        <div class="submenu">

            <a href="perfil.jsp">
                Mi Perfil
            </a>

            <a href="Controlador?accion=logout">
                Cerrar Sesión
            </a>

        </div>

    </div>

</div>

</header>

<main>

    <section class="titulo-seccion">
        <h2>Módulos principales</h2>
        <p>Selecciona un módulo para gestionar el sistema.</p>
    </section>

    <section class="grid-modulos">

        <!-- PRODUCTOS -->

        <article class="modulo-card">

            <i class="fa-solid fa-boxes modulo-icono"></i>

            <div class="modulo-titulo">
                Productos
            </div>

            <div class="modulo-rol">
                Disponible
            </div>

            <p class="modulo-descripcion">
                Registro, consulta, edición y eliminación de productos.
            </p>

            <a href="Controlador?accion=listarProducto"
               class="modulo-boton">
                Entrar
            </a>

        </article>

        <!-- CATEGORÍAS -->

        <article class="modulo-card">

            <i class="fa-solid fa-tags modulo-icono"></i>

            <div class="modulo-titulo">
                Categorías
            </div>

            <div class="modulo-rol">
                Disponible
            </div>

            <p class="modulo-descripcion">
                Gestión de categorías asociadas a los productos.
            </p>

            <a href="Controlador?accion=listarCategoria"
               class="modulo-boton">
                Entrar
            </a>
            </article>  
<!-- Inventario -->
<article class="modulo-card">

    <i class="fa-solid fa-warehouse modulo-icono"></i>

    <div class="modulo-titulo">
        Inventario
    </div>

    <div class="modulo-rol">
        Rol: Auxiliar de Almacén
    </div>

    <p class="modulo-descripcion">
        Consulta de stock, alertas de inventario y disponibilidad de productos.
    </p>

    <a href="#inventario" class="modulo-boton">
        Entrar
    </a>

</article>

<!-- Movimientos -->
<article class="modulo-card">

    <i class="fa-solid fa-exchange-alt modulo-icono"></i>

    <div class="modulo-titulo">
        Movimientos
    </div>

    <div class="modulo-rol">
        Rol: Auxiliar de Almacén
    </div>

    <p class="modulo-descripcion">
        Registro de entradas y salidas de productos del inventario.
    </p>

    <a href="#movimientos" class="modulo-boton">
        Entrar
    </a>

</article>
   <!-- Proveedores -->
<article class="modulo-card">

    <i class="fa-solid fa-truck modulo-icono"></i>

    <div class="modulo-titulo">
        Proveedores
    </div>
    <div class="modulo-rol">
        Rol: Administrador
    </div>

    <p class="modulo-descripcion">
        Gestión de proveedores, contactos y condiciones comerciales.
    </p>

    <a href="#" class="modulo-boton">
        Entrar
    </a>

</article>

<!-- Clientes -->
<article class="modulo-card">

    <i class="fa-solid fa-users modulo-icono"></i>

    <div class="modulo-titulo">
        Clientes
    </div>

    <div class="modulo-rol">
        Rol: Comercial
    </div>

    <p class="modulo-descripcion">
        Registro de clientes, contactos e información comercial.
    </p>

    <a href="#" class="modulo-boton">
        Entrar
    </a>

</article>

<!-- Solicitudes -->
<article class="modulo-card">

    <i class="fa-solid fa-file-signature modulo-icono"></i>

    <div class="modulo-titulo">
        Solicitudes
    </div>

    <div class="modulo-rol">
        Rol: Comercial
    </div>

    <p class="modulo-descripcion">
        Creación y seguimiento de solicitudes internas de pedido.
    </p>

    <a href="#" class="modulo-boton">
        Entrar
    </a>

</article>

<!-- Compras -->
<article class="modulo-card">

    <i class="fa-solid fa-cart-shopping modulo-icono"></i>

    <div class="modulo-titulo">
        Compras
    </div>

    <div class="modulo-rol">
        Rol: Administrador
    </div>

    <p class="modulo-descripcion">
        Órdenes de compra, recepción de mercancía y abastecimiento.
    </p>

    <a href="#" class="modulo-boton">
        Entrar
    </a>

</article>

<!-- Usuarios -->
<article class="modulo-card">

    <i class="fa-solid fa-user modulo-icono"></i>

    <div class="modulo-titulo">
        Usuarios
    </div>

    <div class="modulo-rol">
        Rol: Administrador
    </div>

    <p class="modulo-descripcion">
        Administración de cuentas de usuario y acceso al sistema.
    </p>

    <a href="#" class="modulo-boton">
        Entrar
    </a>

</article>

<!-- Roles -->
<article class="modulo-card">

    <i class="fa-solid fa-user-shield modulo-icono"></i>

    <div class="modulo-titulo">
        Roles
    </div>

    <div class="modulo-rol">
        Rol: Administrador
    </div>

    <p class="modulo-descripcion">
        Gestión de roles, permisos y niveles de acceso del sistema.
    </p>

    <a href="#" class="modulo-boton">
        Entrar
    </a>

</article>


    </section>

</main>

<footer>
    © 2026 Sistema de Inventarios - Desarrollado por Junior Herrera
</footer>

</body>
</html>