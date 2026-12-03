<%@page import="java.util.ArrayList"%>
<%@page import="model.Categoria"%>
<%@page import="model.CategoriaDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    ArrayList<Categoria> lista = new CategoriaDAO().getAll();
%>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <title>Categorias</title>
    <link rel="icon" type="image/png" href="${pageContext.request.contextPath}/imagens/icone.png">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <%@include file="/home/app/menu.jsp" %>

    <div class="container">
        <div class="card">
            <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 16px;">
                <h2>Categorias</h2>
                <a href="${pageContext.request.contextPath}/home/app/adm/categoria_form.jsp?action=new" class="btn btn-primary">+ Nova Categoria</a>
            </div>

            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Nome</th>
                        <th>Descrição</th>
                        <th>Ações</th>
                    </tr>
                </thead>
                <tbody>
                    <% for (Categoria c : lista) { %>
                        <tr>
                            <td><%= c.getId() %></td>
                            <td><%= c.getNome() %></td>
                            <td><%= (c.getDescricao() != null) ? c.getDescricao() : "-" %></td>
                            <td>
                                <a href="${pageContext.request.contextPath}/home/app/adm/categoria_form.jsp?action=update&id=<%= c.getId() %>" class="btn btn-warning">Editar</a>
                                <a href="${pageContext.request.contextPath}/home?task=categoria&action=delete&id=<%= c.getId() %>"
                                   class="btn btn-danger" onclick="return confirm('Excluir esta categoria?');">Excluir</a>
                            </td>
                        </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>