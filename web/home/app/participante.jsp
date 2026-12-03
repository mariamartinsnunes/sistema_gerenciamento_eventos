<%@page import="java.util.ArrayList"%>
<%@page import="model.Participante"%>
<%@page import="model.ParticipanteDAO"%>
<%@page import="model.Evento"%>
<%@page import="model.EventoDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    ArrayList<Participante> lista = new ParticipanteDAO().getAll();
    EventoDAO evDao = new EventoDAO();
%>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <title>Participantes</title>
    <link rel="icon" type="image/png" href="${pageContext.request.contextPath}/imagens/icone.png">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <%@include file="/home/app/menu.jsp" %>

    <div class="container">
        <div class="card">
            <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 16px;">
                <h2>Participantes</h2>
                <a href="${pageContext.request.contextPath}/home/app/participante_form.jsp?action=new" class="btn btn-primary">+ Novo Participante</a>
            </div>

            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Nome</th>
                        <th>CPF</th>
                        <th>E-mail</th>
                        <th>Telefone</th>
                        <th>Evento</th>
                        <th>Ações</th>
                    </tr>
                </thead>
                <tbody>
                    <% for (Participante p : lista) {
                        Evento ev = evDao.getUnique(p.getEventoId());
                    %>
                        <tr>
                            <td><%= p.getId() %></td>
                            <td><%= p.getNome() %></td>
                            <td><%= p.getCpf() %></td>
                            <td><%= p.getEmail() %></td>
                            <td><%= (p.getTelefone() != null) ? p.getTelefone() : "-" %></td>
                            <td><%= (ev != null) ? ev.getTitulo() : p.getEventoId() %></td>
                            <td>
                                <a href="${pageContext.request.contextPath}/home/app/participante_form.jsp?action=update&id=<%= p.getId() %>" class="btn btn-warning">Editar</a>
                                <a href="${pageContext.request.contextPath}/home?task=participante&action=delete&id=<%= p.getId() %>"
                                   class="btn btn-danger" onclick="return confirm('Excluir este participante?');">Excluir</a>
                            </td>
                        </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>