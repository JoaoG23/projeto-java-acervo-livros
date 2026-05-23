<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Cadastrar Livro - Biblioteca Cesumar</title>
    <link rel="stylesheet" type="text/css" href="resources/css/style.css">
</head>
<body>
    <nav>
        <a href="livros">Listagem</a>
        <a href="cadastro.jsp">Cadastrar</a>
    </nav>

    <div class="container container-small">
        <h2>Novo Livro</h2>
        
        <% if ("erro".equals(request.getParameter("status"))) { %>
            <div class="alert alert-error">Por favor, preencha todos os campos corretamente.</div>
        <% } %>

        <form action="livros" method="POST">
            <input type="hidden" name="acao" value="cadastrar">
            
            <div class="form-group">
                <label>Título</label>
                <input type="text" name="titulo" placeholder="Ex: O Código Limpo" required>
            </div>
            
            <div class="form-group">
                <label>Autor</label>
                <input type="text" name="autor" placeholder="Ex: Robert C. Martin" required>
            </div>
            
            <div class="form-group">
                <label>Ano de Publicação</label>
                <input type="number" name="ano" placeholder="Ex: 2008" required>
            </div>
            
            <div class="form-group">
                <label>ISBN</label>
                <input type="text" name="isbn" placeholder="Ex: 978-0132350884" required>
            </div>
            
            <button type="submit" class="btn btn-primary">Salvar Livro</button>
        </form>
    </div>
</body>
</html>