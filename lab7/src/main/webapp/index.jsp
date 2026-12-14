<%@ page contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"
         import="jakarta.servlet.http.Cookie,java.net.URLEncoder,java.nio.charset.StandardCharsets,java.util.Date" %>

<%
    request.setCharacterEncoding("UTF-8");

    if ("POST".equalsIgnoreCase(request.getMethod())) {

        String username = request.getParameter("username");
        String color = request.getParameter("color");

        Cookie userCookie = new Cookie(
                "username",
                URLEncoder.encode(username, StandardCharsets.UTF_8)
        );

        Cookie colorCookie = new Cookie("pageColor", color);

        userCookie.setMaxAge(3600);
        colorCookie.setMaxAge(3600);

        userCookie.setPath(request.getContextPath());
        colorCookie.setPath(request.getContextPath());

        response.addCookie(userCookie);
        response.addCookie(colorCookie);

        Integer count = (Integer) session.getAttribute("count");

        if (count == null) {
            count = 0;
        }

        String lastVisit = (String) session.getAttribute("lastVisit");

        if (lastVisit == null) {
            lastVisit = "Первое обращение";
        }

        session.setAttribute("previousVisit", lastVisit);
        session.setAttribute("lastVisit", new Date().toString());
        session.setAttribute("count", count + 1);

        response.sendRedirect("result.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Параметры пользователя</title>
</head>

<body>

<h1>Введите данные</h1>

<form method="post">

    Имя:
    <input type="text" name="username" required>

    <br><br>

    Цвет страницы:

    <select name="color">
        <option value="lightblue">Голубой</option>
        <option value="lightgreen">Зелёный</option>
        <option value="lightyellow">Жёлтый</option>
        <option value="pink">Розовый</option>
    </select>

    <br><br>

    <input type="submit" value="Отправить">

</form>

</body>
</html>