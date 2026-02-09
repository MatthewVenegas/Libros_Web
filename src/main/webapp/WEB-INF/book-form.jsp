<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8"/>
    <title>Formulario</title>
    <style>
        body { font-family: sans-serif; background-color: #ffffff; padding: 30px; color: #333; }
        h1 { color: #8b0000; margin-bottom: 20px; }

        .field { margin-bottom: 15px; }
        label { display: block; margin-bottom: 5px; font-weight: bold; color: #444; }
        input { width: 350px; padding: 8px; border: 1px solid #ccc; border-radius: 2px; display: block; }

        .actions { margin-top: 25px; }
        button { background-color: #8b0000; color: white; border: none; padding: 10px 20px; border-radius: 4px; cursor: pointer; font-weight: bold; }
        .btn-cancel { text-decoration: none; color: #444; margin-left: 15px; font-size: 14px; border: 1px solid #ccc; padding: 8px 15px; border-radius: 4px; }

        .id-text { color: #8b0000; font-weight: bold; }
    </style>
</head>
<body>

<c:set var="isUpdate" value="${formAction == 'update'}"/>
<h1>
    <c:choose>
        <c:when test="${isUpdate}">Modificar Libro</c:when>
        <c:otherwise>Registrar Nuevo Libro</c:otherwise>
    </c:choose>
</h1>

<form method="post" action="${pageContext.request.contextPath}/books">
    <input type="hidden" name="action" value="${formAction}"/>

    <c:if test="${isUpdate}">
        <input type="hidden" name="id" value="${book.id}"/>
        <div class="field">
            <label>ID:</label>
            <span class="id-text"><c:out value="${book.id}"/></span>
        </div>
    </c:if>

    <div class="field">
        <label>Título</label>
        <input type="text" name="title" value="${book.title}" required/>
    </div>

    <div class="field">
        <label>Autor</label>
        <input type="text" name="author" value="${book.author}" required/>
    </div>

    <div class="field">
        <label>Precio</label>
        <input type="number" name="price" value="${book.price}" step="0.01" min="0" required/>
    </div>

    <div class="actions">
        <button type="submit">Guardar</button>
        <a href="${pageContext.request.contextPath}/books" class="btn-cancel">Volver</a>
    </div>
</form>

</body>
</html>