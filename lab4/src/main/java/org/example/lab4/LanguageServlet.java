package org.example.lab4;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.Locale;
import java.util.ResourceBundle;

@WebServlet(name = "languageServlet", value = "/language")
public class LanguageServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response) throws IOException {

        String lang = request.getParameter("lang");

        if (lang == null) {
            response.sendError(406, "Ожидался параметр lang");
            return;
        }

        if (!lang.equalsIgnoreCase("ru")
                && !lang.equalsIgnoreCase("en")) {
            response.sendError(406, "Параметр lang может быть ru или en");
            return;
        }

        response.setContentType("text/html;charset=UTF-8");

        ResourceBundle messages;

        if (lang.equalsIgnoreCase("en")) {
            messages = ResourceBundle.getBundle(
                    "Messages", Locale.ENGLISH);
        } else {
            messages = ResourceBundle.getBundle(
                    "Messages", Locale.ROOT);
        }

        PrintWriter out = response.getWriter();

        out.println("<html>");
        out.println("<body>");

        out.println("<h1>" +
                messages.getString("title") +
                "</h1>");

        out.println("<p>" +
                messages.getString("text") +
                "</p>");

        out.println("</body>");
        out.println("</html>");
    }
}