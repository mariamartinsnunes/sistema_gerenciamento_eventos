<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-BR">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Login</title>
        <link rel="icon" type="image/png" href="${pageContext.request.contextPath}/imagens/icone.png">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    </head>
    <body>
        <%
            String emailSalvo = "";
            Cookie[] cookies = request.getCookies();
            if (cookies != null) {
                for (Cookie c : cookies) {
                    if ("email".equals(c.getName())) {
                        emailSalvo = c.getValue();
                        break;
                    }
                }
            }
            String msg = (String) request.getAttribute("msg");
        %>
        
        <div class="card login-box">
            <h2>Acesso ao Sistema de Eventos</h2>

            <% if (msg != null) { %>
                <div class="alert-error"><%= msg %></div>
            <% } %>

            <form action="${pageContext.request.contextPath}/home" method="POST">
                <input type="hidden" name="task" value="login">

                <div class="form-group">
                    <label for="email">E-mail:</label>
                    <input type="email" id="email" name="email" value="<%= emailSalvo %>"
                           pattern="^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$"
                           title="Digite um e-mail válido" required>
                </div>

                <div class="form-group">
                    <label for="senha">Senha:</label>
                    <input type="password" id="senha" name="senha" required>
                </div>

                <button type="submit" class="btn btn-primary" style="width: 100%;">Entrar</button>
            </form>
        </div>
    </body>
</html>