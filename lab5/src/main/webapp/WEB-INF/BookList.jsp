<%@ page language="java"
         contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Список книг</title>
</head>
<body>

<%
    request.setCharacterEncoding("UTF-8");

    String name = request.getParameter("name");

    if (name == null || name.isBlank()) {
        request.getRequestDispatcher("/WEB-INF/ErrorManager.jsp")
               .forward(request, response);
        return;
    }
%>

<h1>Список книг читателя <%= name %></h1>

<%@ include file="ListData.jsp" %>

</body>
</html>