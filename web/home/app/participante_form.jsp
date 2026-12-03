<%@page import="java.util.ArrayList"%>
<%@page import="model.Participante"%>
<%@page import="model.ParticipanteDAO"%>
<%@page import="model.Evento"%>
<%@page import="model.EventoDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String action = request.getParameter("action");
    if (action == null) action = "new";

    Participante part = null;
    if ("update".equals(action) && request.getParameter("id") != null) {
        int id = Integer.parseInt(request.getParameter("id"));
        part = new ParticipanteDAO().getUnique(id);
    }

    ArrayList<Evento> eventos = new EventoDAO().getAll();
%>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <title>Formulário de Participante</title>
    <link rel="icon" type="image/png" href="${pageContext.request.contextPath}/imagens/icone.png">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <%@include file="/home/app/menu.jsp" %>

    <div class="container">
        <div class="card">
            <h2><%= "update".equals(action) ? "Editar Participante" : "Novo Participante" %></h2>

            <form action="${pageContext.request.contextPath}/home" method="POST">
                <input type="hidden" name="task" value="participante">
                <input type="hidden" name="action" value="<%= action %>">
                <input type="hidden" name="id" value="<%= (part != null) ? part.getId() : 0 %>">

                <div class="form-grid">
                    <div class="form-group">
                        <label for="nome">Nome:</label>
                        <input type="text" id="nome" name="nome" value="<%= (part != null) ? part.getNome() : "" %>" required>
                    </div>

                    <div class="form-group">
                        <label for="cpf">CPF (000.000.000-00):</label>
                        <input type="text" id="cpf" name="cpf" value="<%= (part != null) ? part.getCpf() : "" %>"
                               pattern="^\d{3}\.\d{3}\.\d{3}-\d{2}$"
                               placeholder="000.000.000-00"
                               title="Digite o CPF no formato 000.000.000-00" required>
                    </div>

                    <div class="form-group">
                        <label for="email">E-mail:</label>
                        <input type="email" id="email" name="email" value="<%= (part != null) ? part.getEmail() : "" %>"
                               pattern="^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$"
                               title="Digite um e-mail válido" required>
                    </div>

                    <div class="form-group">
                        <label for="telefone">Telefone ((00) 00000-0000):</label>
                        <input type="text" id="telefone" name="telefone"
                               value="<%= (part != null && part.getTelefone() != null) ? part.getTelefone() : "" %>"
                               pattern="^\(\d{2}\)\s?\d{4,5}-\d{4}$"
                               placeholder="(11) 99999-9999"
                               title="Digite no formato (00) 00000-0000">
                    </div>

                    <div class="form-group">
                        <label for="evento_id">Evento:</label>
                        <select id="evento_id" name="evento_id" required>
                            <option value="">Selecione...</option>
                            <% for (Evento e : eventos) { %>
                                <option value="<%= e.getId() %>" <%= (part != null && part.getEventoId() == e.getId()) ? "selected" : "" %>>
                                    <%= e.getTitulo() %> (<%= e.getDataEvento() %>)
                                </option>
                            <% } %>
                        </select>
                    </div>
                </div>

                <button type="submit" class="btn btn-primary">Salvar</button>
                <a href="${pageContext.request.contextPath}/home/app/participante.jsp" class="btn btn-secondary">Voltar</a>
            </form>
        </div>
    </div>
</body>
</html>