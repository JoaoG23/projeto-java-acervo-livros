# Projeto Java Acervo de Livros

Aplicação web simples em Java Servlet/JSP para gerenciar um acervo de livros.

## Requisitos
- Java 11
- Maven 3+
- IDE ou editor de sua preferência

## Como executar
1. Abra o terminal na raiz do projeto.
2. Instale dependências e compile:
   ```bash
   mvn clean package
   ```
3. Inicie o servidor embutido Tomcat:
   ```bash
   mvn tomcat7:run
   ```
4. Acesse no navegador:
   ```
   http://localhost:8080/
   ```

## Estrutura principal
- `src/main/java/com/biblioteca/controller/LivroServlet.java` - servlet de controle
- `src/main/java/com/biblioteca/model/Livro.java` - modelo de livro
- `src/main/webapp/cadastro.jsp` - formulário de cadastro
- `src/main/webapp/listaLivros.jsp` - listagem de livros
- `src/main/webapp/WEB-INF/web.xml` - configuração do webapp

## Observações
- O projeto gera um arquivo WAR chamado `biblioteca.war`.
- A aplicação usa `javax.servlet-api` (escopo provided) e `jstl`.
- Não há banco de dados configurado por padrão; os dados são tratados em memória durante a execução.

## Dicas rápidas
- Para mudar a porta, edite `<port>` no `pom.xml` dentro do plugin `tomcat7-maven-plugin`.
- Após alterações no código, pare o Tomcat e execute novamente `mvn tomcat7:run`.
