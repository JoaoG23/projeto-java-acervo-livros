<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Acervo - Biblioteca Cesumar</title>
    <link rel="stylesheet" type="text/css" href="resources/css/style.css">
</head>
<body>
    <nav>
        <a href="livros">Listagem</a>
        <a href="cadastro.jsp">Cadastrar</a>
    </nav>

    <div class="container">
        <h2>Acervo da Biblioteca</h2>

        <c:if test="${param.status == 'sucesso'}">
            <div class="alert alert-success">Livro cadastrado com sucesso!</div>
        </c:if>
        <c:if test="${param.status == 'excluido'}">
            <div class="alert alert-deleted">Livro removido do acervo.</div>
        </c:if>

        <c:choose>
            <c:when test="${not empty livros}">
                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Título</th>
                            <th>Autor</th>
                            <th>Ano</th>
                            <th>ISBN</th>
                            <th>Ações</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="livro" items="${livros}">
                            <tr>
                                <td>${livro.id}</td>
                                <td><strong>${livro.titulo}</strong></td>
                                <td>${livro.autor}</td>
                                <td>${livro.anoPublicacao}</td>
                                <td><code>${livro.isbn}</code></td>
                                <td>
                                    <form action="livros" method="POST" style="margin:0;" onsubmit="return confirm('Tem certeza que deseja excluir este livro?')">
                                        <input type="hidden" name="acao" value="excluir">
                                        <input type="hidden" name="id" value="${livro.id}">
                                        <button type="submit" class="btn btn-delete">Excluir</button>
                                    </form>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </c:when>
            <c:otherwise>
                <div class="empty-msg">Nenhum livro cadastrado no momento.</div>
            </c:otherwise>
        </c:choose>
    </div>
</body>
</html>