<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <title>Menu Principal</title>
    <link rel="icon" type="image/png" href="${pageContext.request.contextPath}/imagens/icone.png">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <jsp:include page="/home/app/navbar.jsp" />

    <div class="container">
        <div class="card">
            <div style="display: flex; align-items: center; justify-content: center; gap: 12px;">
                <img src="${pageContext.request.contextPath}/imagens/icone01.png" style="width: 80px; height: 80px; object-fit: contain;">
                <h1 style="margin: 0;">Sistema de Gerenciamento de Eventos</h1>
                <img src="${pageContext.request.contextPath}/imagens/icone02.png" style="width: 80px; height: 80px; object-fit: contain;">
            </div>
        </div>
    </div>
</body>
</html>