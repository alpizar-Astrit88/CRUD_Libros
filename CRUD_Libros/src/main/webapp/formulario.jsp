<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <title>Formulario de Libro</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    </head>
    <body class="bg-light">
        <nav class="navbar navbar-dark bg-primary mb-4">
            <div class="container">
                <a class="navbar-brand" href="libros">← Volver al Catálogo</a>
            </div>
        </nav>

        <div class="container" style="max-width: 600px;">
            <div class="card shadow">
                <div class="card-header bg-primary text-white">
                    <h4 class="mb-0">${not empty libro ? 'Editar Libro' : 'Nuevo Libro'}</h4>
                </div>
                <div class="card-body">
                    <c:if test="${not empty error}">
                        <div class="alert alert-danger">${error}</div>
                    </c:if>

                    <form action="libros" method="POST">
                        <input type="hidden" name="action" value="${not empty libro ? 'actualizar' : 'insertar'}">
                        <c:if test="${not empty libro}">
                            <input type="hidden" name="id" value="${libro.id}">
                        </c:if>

                        <div class="mb-3">
                            <label class="form-label">Título</label>
                            <input type="text" name="titulo" class="form-control" required value="${libro.titulo}">
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Autor</label>
                            <input type="text" name="autor" class="form-control" required value="${libro.autor}">
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Descripción</label>
                            <textarea name="descripcion" class="form-control" rows="3" required>${libro.descripcion}</textarea>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">URL de la Imagen</label>
                            <input type="url" name="imagenUrl" class="form-control" 
                                   placeholder="https://..." required value="${libro.imagenUrl}">
                        </div>

                        <button type="submit" class="btn btn-primary">💾 Guardar</button>
                        <a href="libros" class="btn btn-secondary">Cancelar</a>
                    </form>
                </div>
            </div>
        </div>
    </body>
</html>
