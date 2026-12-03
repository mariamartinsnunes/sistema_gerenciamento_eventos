<%@page import="model.Usuario"%>

<%
    String nomeUsuarioSessao = "";
    Usuario usuarioSessao = null;
    if ((session != null) && (session.getAttribute("usuario_sessao") != null)) {
        usuarioSessao = (Usuario) session.getAttribute("usuario_sessao");
        nomeUsuarioSessao = usuarioSessao.getId() + " - " + usuarioSessao.getNome();
    }
%>

<nav class="navbar">
    <a href="${pageContext.request.contextPath}/home/app/menu.jsp" class="brand">SG Eventos</a>
    <ul>
        <li><a href="${pageContext.request.contextPath}/home/app/menu.jsp">Home</a></li>
        <li><a href="${pageContext.request.contextPath}/home/app/evento.jsp">Eventos</a></li>
        <li><a href="${pageContext.request.contextPath}/home/app/participante.jsp">Participantes</a></li>

        <% if ((usuarioSessao != null) && ("ADMIN".equalsIgnoreCase(usuarioSessao.getPerfil()))) { %>
            <li><a href="${pageContext.request.contextPath}/home/app/adm/categoria.jsp">Categorias</a></li>
            <li><a href="${pageContext.request.contextPath}/home/app/adm/usuario.jsp">Usuários</a></li>
        <% } %>
    </ul>
    <div>
        <a href="${pageContext.request.contextPath}/home?task=logout" class="btn-sair"><%= nomeUsuarioSessao %> -- Logout</a>
    </div>
</nav>