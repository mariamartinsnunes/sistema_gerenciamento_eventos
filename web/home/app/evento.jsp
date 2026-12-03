<%@page import="java.util.ArrayList"%>
<%@page import="model.Evento"%>
<%@page import="model.EventoDAO"%>
<%@page import="model.Categoria"%>
<%@page import="model.CategoriaDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    ArrayList<Evento> lista = new EventoDAO().getAll();
    CategoriaDAO catDao = new CategoriaDAO();
%>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <title>Eventos</title>
    <link rel="icon" type="image/png" href="${pageContext.request.contextPath}/imagens/icone.png">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <%@include file="/home/app/menu.jsp" %>

    <div class="container">
        <div class="card">
            <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 16px;">
                <h2>Eventos</h2>
                <a href="${pageContext.request.contextPath}/home/app/evento_form.jsp?action=new" class="btn btn-primary">+ Novo Evento</a>
            </div>

            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Título</th>
                        <th>Categoria</th>
                        <th>Data / Horário</th>
                        <th>Local</th>
                        <th>Vagas</th>
                        <th>Ações</th>
                    </tr>
                </thead>
                <tbody>
                    <% for (Evento e : lista) {
                        Categoria cat = catDao.getUnique(e.getCategoriaId());
                    %>
                        <tr>
                            <td><%= e.getId() %></td>
                            <td><%= e.getTitulo() %></td>
                            <td><%= (cat != null) ? cat.getNome() : e.getCategoriaId() %></td>
                            <td><%= e.getDataEvento() %> às <%= e.getHorario() %></td>
                            <td><%= e.getLocalEvento() %></td>
                            <td><%= e.getVagas() %></td>
                            <td>
                                <a href="${pageContext.request.contextPath}/home/app/evento_form.jsp?action=update&id=<%= e.getId() %>" class="btn btn-warning">Editar</a>
                                <a href="${pageContext.request.contextPath}/home?task=evento&action=delete&id=<%= e.getId() %>"
                                   class="btn btn-danger" onclick="return confirm('Excluir este evento?');">Excluir</a>
                            </td>
                        </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>