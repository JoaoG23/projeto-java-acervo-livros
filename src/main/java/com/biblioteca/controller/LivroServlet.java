package com.biblioteca.controller;

import com.biblioteca.model.Livro;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/livros")
public class LivroServlet extends HttpServlet {
    private static List<Livro> acervo = new ArrayList<>();
    private static Long contadorId = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setAttribute("livros", acervo);
        request.getRequestDispatcher("/listaLivros.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String acao = request.getParameter("acao");

        if ("cadastrar".equals(acao)) {
            String titulo = request.getParameter("titulo");
            String autor = request.getParameter("autor");
            String anoStr = request.getParameter("ano");
            String isbn = request.getParameter("isbn");

            if (titulo == null || titulo.isEmpty() || autor == null || autor.isEmpty() || isbn == null || isbn.isEmpty()) {
                response.sendRedirect("cadastro.jsp?status=erro");
                return;
            }

            int ano = Integer.parseInt(anoStr);
            acervo.add(new Livro(contadorId++, titulo, autor, ano, isbn));
            response.sendRedirect("livros?status=sucesso");
        } else if ("excluir".equals(acao)) {
            String idStr = request.getParameter("id");
            Long id = Long.parseLong(idStr);
            acervo.removeIf(l -> l.getId().equals(id));
            response.sendRedirect("livros?status=excluido");
        }
    }
}
