<%@page import="model.Usuario"%>
<%@page import="model.UsuarioDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String action = request.getParameter("action");
    if (action == null) action = "new";

    Usuario us = null;
    if ("update".equals(action) && request.getParameter("id") != null) {
        int id = Integer.parseInt(request.getParameter("id"));
        us = new UsuarioDAO().getUnique(id);
    }
%>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <title>Formulário de Usuário</title>
    <link rel="icon" type="image/png" href="${pageContext.request.contextPath}/imagens/icone.png">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <%@include file="/home/app/menu.jsp" %>

    <div class="container">
        <div class="card">
            <h2><%= "update".equals(action) ? "Editar Usuário" : "Novo Usuário" %></h2>

            <form action="${pageContext.request.contextPath}/home" method="POST">
                <input type="hidden" name="task" value="usuario">
                <input type="hidden" name="action" value="<%= action %>">
                <input type="hidden" name="id" value="<%= (us != null) ? us.getId() : 0 %>">

                <div class="form-grid">
                    <div class="form-group">
                        <label for="nome">Nome:</label>
                        <input type="text" id="nome" name="nome" value="<%= (us != null) ? us.getNome() : "" %>" required>
                    </div>

                    <div class="form-group">
                        <label for="email">E-mail:</label>
                        <input type="email" id="email" name="email" value="<%= (us != null) ? us.getEmail() : "" %>"
                               pattern="^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$"
                               title="Digite um e-mail válido" required>
                    </div>

                    <div class="form-group">
                        <label for="senha"><%= "update".equals(action) ? "Senha (mantida se não alterar):" : "Senha:" %></label>
                        <input type="password" id="senha" name="senha"
                               value="<%= (us != null) ? us.getSenha() : "" %>" required>
                    </div>

                    <div class="form-group">
                        <label for="perfil">Perfil:</label>
                        <select id="perfil" name="perfil" required>
                            <option value="ORGANIZADOR" <%= (us != null && "ORGANIZADOR".equals(us.getPerfil())) ? "selected" : "" %>>ORGANIZADOR</option>
                            <option value="ADMIN" <%= (us != null && "ADMIN".equals(us.getPerfil())) ? "selected" : "" %>>ADMIN</option>
                        </select>
                    </div>
                </div>

                <button type="submit" class="btn btn-primary">Salvar</button>
                <a href="${pageContext.request.contextPath}/home/app/adm/usuario.jsp" class="btn btn-secondary">Voltar</a>
            </form>
        </div>
    </div>
</body>
</html>