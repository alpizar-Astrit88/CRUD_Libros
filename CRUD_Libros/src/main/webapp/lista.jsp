<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <title>Gestión de Libros</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    </head>
    <body class="bg-light">
        <nav class="navbar navbar-expand-lg navbar-dark bg-primary mb-4">
            <div class="container">
                <a class="navbar-brand" href="libros">📚 Biblioteca CRUD</a>
                <a href="libros?action=nuevo" class="btn btn-success">+ Nuevo Libro</a>
            </div>
        </nav>

        <div class="container">
            <!-- Mensajes de éxito -->
            <c:if test="${not empty mensaje}">
                <div class="alert alert-success alert-dismissible fade show">
                    ${mensaje}
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>
            <!-- Mensajes de error -->
            <c:if test="${not empty error}">
                <div class="alert alert-danger alert-dismissible fade show">
                    ${error}
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>

            <h2 class="mb-4">Catálogo de Libros</h2>

            <!-- GRID DE CARDS con Bootstrap -->
            <div class="row row-cols-1 row-cols-md-3 g-4">
                <c:forEach var="libro" items="${libros}">
                    <div class="col">
                        <div class="card h-100 shadow-sm">
                            <img src="${libro.imagenUrl}" class="card-img-top p-3" 
                                 alt="${libro.titulo}" style="height: 250px; object-fit: contain; background-color: #f8f9fa;">
                            <div class="card-body">
                                <h5 class="card-title">${libro.titulo}</h5>
                                <h6 class="card-subtitle mb-2 text-muted">Por: ${libro.autor}</h6>
                                <p class="card-text">${libro.descripcion}</p>
                            </div>
                            <div class="card-footer bg-white border-0 pb-3">
                                <a href="libros?action=editar&id=${libro.id}" class="btn btn-warning btn-sm">✏️ Editar</a>
                                <a href="libros?action=eliminar&id=${libro.id}" class="btn btn-danger btn-sm" 
                                   onclick="return confirm('¿Eliminar este libro?');">🗑️ Eliminar</a>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>