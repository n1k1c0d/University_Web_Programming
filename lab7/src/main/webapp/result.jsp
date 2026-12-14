<%@ page contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"
         import="jakarta.servlet.http.Cookie,java.net.URLDecoder,java.nio.charset.StandardCharsets" %>

<%
    String username = "Не задано";
    String color = "white";

    Cookie[] cookies = request.getCookies();

    if (cookies != null) {

        for (Cookie cookie : cookies) {

            if ("username".equals(cookie.getName())) {
                username = URLDecoder.decode(
                        cookie.getValue(),
                        StandardCharsets.UTF_8
                );
            }

            if ("pageColor".equals(cookie.getName())) {
                color = cookie.getValue();
            }
        }
    }

    Integer count = (Integer) session.getAttribute("count");
    String previousVisit =
            (String) session.getAttribute("previousVisit");
%>

<!DOCTYPE html>
<html>

<head>
    <meta charset="UTF-8">
    <title>Результат</title>
</head>

<body style="background-color: <%= color %>">

<h1>Данные пользователя</h1>

<p>Имя: <b><%= username %></b></p>

<p>Количество обращений: <b><%= count %></b></p>

<p>Предыдущее обращение: <b><%= previousVisit %></b></p>

<br>

<a href="index.jsp">Вернуться</a>

</body>
</html>