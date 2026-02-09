<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8"/>
    <title>Lista de Libros</title>
    <style>
        body { font-family: sans-serif; background-color: #ffffff; margin: 0; padding: 20px; color: #333; }
        h1 { color: #8b0000; border-bottom: 2px solid #8b0000; padding-bottom: 5px; }

        .btn-new { display: inline-block; background-color: #8b0000; color: white; padding: 8px 15px; text-decoration: none; border-radius: 4px; margin-bottom: 15px; font-size: 14px; }

        table { border-collapse: collapse; width: 100%; margin-top: 10px; }
        th { background-color: #8b0000; color: white; text-align: left; padding: 10px; border: 1px solid #8b0000; }
        td { padding: 10px; border: 1px solid #ccc; }

        .actions a { text-decoration: none; font-weight: bold; font-size: 13px; margin-right: 10px; }
        .edit { color: #444; }
        .delete { color: #8b0000; }

        .error { padding: 10px; margin-bottom: 15px; background: #ffeeee; color: #8b0000; border: 1px solid #8b0000; }
    </style>
</head>
<body>

<h1>Listado de Libros</h1>

<c:if test="${not empty error}">
    <div class="error"><c:out value="${error}"/></div>
</c:if>

<a href="${pageContext.request.contextPath}/books?action=new" class="btn-new">Agregar Nuevo Libro</a>

<table>
    <thead>
    <tr>
        <th>ID</th>
        <th>Título</th>
        <th>Autor</th>
        <th>Precio</th>
        <th>Acciones</th>
    </tr>
    </thead>
    <tbody>
    <c:choose>
        <c:when test="${empty books}">
            <tr><td colspan="5">No hay registros.</td></tr>
        </c:when>
        <c:otherwise>
            <c:forEach var="b" items="${books}">
                <tr>
                    <td><c:out value="${b.id}"/></td>
                    <td><c:out value="${b.title}"/></td>
                    <td><c:out value="${b.author}"/></td>
                    <td>$<c:out value="${b.price}"/></td>
                    <td class="actions">
                        <a href="${pageContext.request.contextPath}/books?action=edit&id=${b.id}" class="edit">Editar</a>
                        <a href="${pageContext.request.contextPath}/books?action=delete&id=${b.id}"
                           class="delete" onclick="return confirm('¿Eliminar registro?');">Eliminar</a>
                    </td>
                </tr>
            </c:forEach>
        </c:otherwise>
    </c:choose>
    </tbody>
</table>

</body>
</html>