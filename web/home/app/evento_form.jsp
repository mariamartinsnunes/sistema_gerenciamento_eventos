<%@page import="java.util.ArrayList"%>
<%@page import="model.Evento"%>
<%@page import="model.EventoDAO"%>
<%@page import="model.Categoria"%>
<%@page import="model.CategoriaDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String action = request.getParameter("action");
    if (action == null) action = "new";

    Evento ev = null;
    if ("update".equals(action) && request.getParameter("id") != null) {
        int id = Integer.parseInt(request.getParameter("id"));
        ev = new EventoDAO().getUnique(id);
    }

    ArrayList<Categoria> categorias = new CategoriaDAO().getAll();
%>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <title>Formulário de Evento</title>
    <link rel="icon" type="image/png" href="${pageContext.request.contextPath}/imagens/icone.png">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <%@include file="/home/app/menu.jsp" %>

    <div class="container">
        <div class="card">
            <h2><%= "update".equals(action) ? "Editar Evento" : "Novo Evento" %></h2>

            <form action="${pageContext.request.contextPath}/home" method="POST">
                <input type="hidden" name="task" value="evento">
                <input type="hidden" name="action" value="<%= action %>">
                <input type="hidden" name="id" value="<%= (ev != null) ? ev.getId() : 0 %>">

                <div class="form-grid">
                    <div class="form-group">
                        <label for="titulo">Título:</label>
                        <input type="text" id="titulo" name="titulo" value="<%= (ev != null) ? ev.getTitulo() : "" %>" required>
                    </div>

                    <div class="form-group">
                        <label for="categoria_id">Categoria:</label>
                        <select id="categoria_id" name="categoria_id" required>
                            <option value="">Selecione...</option>
                            <% for (Categoria c : categorias) { %>
                                <option value="<%= c.getId() %>" <%= (ev != null && ev.getCategoriaId() == c.getId()) ? "selected" : "" %>>
                                    <%= c.getNome() %>
                                </option>
                            <% } %>
                        </select>
                    </div>

                    <div class="form-group">
                        <label for="data_evento">Data:</label>
                        <input type="date" id="data_evento" name="data_evento" value="<%= (ev != null) ? ev.getDataEvento() : "" %>" required>
                    </div>

                    <div class="form-group">
                        <label for="horario">Horário:</label>
                        <input type="time" id="horario" name="horario" value="<%= (ev != null) ? ev.getHorario() : "" %>" required>
                    </div>

                    <div class="form-group">
                        <label for="local_evento">Local:</label>
                        <input type="text" id="local_evento" name="local_evento" value="<%= (ev != null) ? ev.getLocalEvento() : "" %>" required>
                    </div>

                    <div class="form-group">
                        <label for="vagas">Vagas:</label>
                        <input type="number" id="vagas" name="vagas" min="1" value="<%= (ev != null) ? ev.getVagas() : "" %>" required>
                    </div>
                </div>

                <div class="form-group">
                    <label for="descricao">Descrição:</label>
                    <input type="text" id="descricao" name="descricao" value="<%= (ev != null && ev.getDescricao() != null) ? ev.getDescricao() : "" %>">
                </div>

                <button type="submit" class="btn btn-primary">Salvar</button>
                <a href="${pageContext.request.contextPath}/home/app/evento.jsp" class="btn btn-secondary">Voltar</a>
            </form>
        </div>
    </div>
</body>
</html>