<%@page import="model.Usuario"%>
<%
    Usuario usuarioNav = (Usuario) session.getAttribute("usuario_sessao");
    String perfilNav = (usuarioNav != null) ? usuarioNav.getPerfil() : "";
%>
<nav class="navbar">
    <a href="${pageContext.request.contextPath}/home/app/menu.jsp" class="brand">
        <div style="display: flex; align-items: center; gap: 12px;">
            <img src="${pageContext.request.contextPath}/imagens/icone.png" style="width: 40px; height: 40px; object-fit: contain;">
            <span>EVENTOS</span>
        </div>
    </a>
    <ul>
        <li><a href="${pageContext.request.contextPath}/home?task=evento">Eventos</a></li>
        <li><a href="${pageContext.request.contextPath}/home?task=participante">Participantes</a></li>
        <% if ("ADMIN".equalsIgnoreCase(perfilNav)) { %>
            <li><a href="${pageContext.request.contextPath}/home?task=categoria">Categorias</a></li>
            <li><a href="${pageContext.request.contextPath}/home?task=usuario">Usuários</a></li>
        <% } %>
    </ul>
    <div>
        <a href="${pageContext.request.contextPath}/home?task=logout" class="btn-sair">Sair</a>
    </div>
</nav>