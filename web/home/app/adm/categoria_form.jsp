<%@page import="model.Categoria"%>
<%@page import="model.CategoriaDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String action = request.getParameter("action");
    if (action == null) action = "new";

    Categoria cat = null;
    if ("update".equals(action) && request.getParameter("id") != null) {
        int id = Integer.parseInt(request.getParameter("id"));
        cat = new CategoriaDAO().getUnique(id);
    }
%>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <title>Formulário de Categoria</title>
    <link rel="icon" type="image/png" href="${pageContext.request.contextPath}/imagens/icone.png">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <%@include file="/home/app/menu.jsp" %>

    <div class="container">
        <div class="card">
            <h2><%= "update".equals(action) ? "Editar Categoria" : "Nova Categoria" %></h2>

            <form action="${pageContext.request.contextPath}/home" method="POST">
                <input type="hidden" name="task" value="categoria">
                <input type="hidden" name="action" value="<%= action %>">
                <input type="hidden" name="id" value="<%= (cat != null) ? cat.getId() : 0 %>">

                <div class="form-grid">
                    <div class="form-group">
                        <label for="nome">Nome:</label>
                        <input type="text" id="nome" name="nome" value="<%= (cat != null) ? cat.getNome() : "" %>" required>
                    </div>

                    <div class="form-group">
                        <label for="descricao">Descrição:</label>
                        <input type="text" id="descricao" name="descricao" value="<%= (cat != null && cat.getDescricao() != null) ? cat.getDescricao() : "" %>">
                    </div>
                </div>

                <button type="submit" class="btn btn-primary">Salvar</button>
                <a href="${pageContext.request.contextPath}/home/app/adm/categoria.jsp" class="btn btn-secondary">Voltar</a>
            </form>
        </div>
    </div>
</body>
</html>