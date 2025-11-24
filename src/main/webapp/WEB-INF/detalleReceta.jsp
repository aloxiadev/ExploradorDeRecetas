<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page contentType="text/html;charset=UTF-8" language="java"%>

<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Detalle Receta</title>
        <link rel="stylesheet" href="/css/base.css">
    </head>
    <body>
        <h1 class="titulo_principal">Detalle Receta</h1>

        <section class="art_receta">
            <c:choose>
                <c:when test="${not empty nombreReceta}">
                    <h3 class="titulo_nombre">${nombreReceta}</h3>
                        <h4 class="titulo_ingredientes">Ingredientes:</h4>
                        <ul class="lista_ingredientes">
                            <c:forEach var="ingredientes" items="${ingredientes}">
                                <li>${ingredientes}</li>
                            </c:forEach>
                        </ul>
                </c:when>
                <c:otherwise>
                    <h5>${mensaje}</h5>
                </c:otherwise>
            </c:choose>
        </section>

        <section class="seccion_volver">
            <a href="/recetas">Volver a la lista de recetas</a>
        </section>
    </body>
</html>