<%@page import="java.util.ArrayList"%>
<%@page import="model.Usuario"%>
<%@page import="model.UsuarioDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    ArrayList<Usuario> lista = new UsuarioDAO().getAll();
%>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <title>Usuários</title>
    <link rel="icon" type="image/png" href="${pageContext.request.contextPath}/imagens/icone.png">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <%@include file="/home/app/menu.jsp" %>

    <div class="container">
        <div class="card">
            <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 16px;">
                <h2>Usuários</h2>
                <a href="${pageContext.request.contextPath}/home/app/adm/usuario_form.jsp?action=new" class="btn btn-primary">+ Novo Usuário</a>
            </div>

            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Nome</th>
                        <th>E-mail</th>
                        <th>Perfil</th>
                        <th>Ações</th>
                    </tr>
                </thead>
                <tbody>
                    <% for (Usuario u : lista) { %>
                        <tr>
                            <td><%= u.getId() %></td>
                            <td><%= u.getNome() %></td>
                            <td><%= u.getEmail() %></td>
                            <td><%= u.getPerfil() %></td>
                            <td>
                                <a href="${pageContext.request.contextPath}/home/app/adm/usuario_form.jsp?action=update&id=<%= u.getId() %>" class="btn btn-warning">Editar</a>
                                <a href="${pageContext.request.contextPath}/home?task=usuario&action=delete&id=<%= u.getId() %>"
                                   class="btn btn-danger" onclick="return confirm('Excluir este usuário?');">Excluir</a>
                            </td>
                        </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>