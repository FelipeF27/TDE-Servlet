package com.exemplo.servlet;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.regex.Pattern;

/**
 * Servlet principal que processa formulário de saudação
 * Realiza validação server-side dos dados recebidos
 */
public class SaudacaoServlet extends HttpServlet {
    
    // Padrão para validação de email
    private static final String EMAIL_PATTERN = 
        "^[a-zA-Z0-9_+&*-]+(?:\\.[a-zA-Z0-9_+&*-]+)*@" +
        "(?:[a-zA-Z0-9-]+\\.)+[a-zA-Z]{2,7}$";
    
    private static final Pattern pattern = Pattern.compile(EMAIL_PATTERN);

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // Redireciona GET para a página inicial
        response.sendRedirect(request.getContextPath() + "/index.html");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Configurar encoding para caracteres especiais
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        response.setContentType("text/html; charset=UTF-8");
        
        // Obter parâmetros do formulário
        String nome = request.getParameter("nome");
        String email = request.getParameter("email");
        
        // Validar dados
        String mensagemErro = validarDados(nome, email);
        
        if (mensagemErro != null) {
            // Dados inválidos - retornar erro 400
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            request.setAttribute("mensagemErro", mensagemErro);
            request.setAttribute("nome", nome);
            request.setAttribute("email", email);
            request.getRequestDispatcher("/erro.jsp").forward(request, response);
        } else {
            // Dados válidos - retornar sucesso 200
            response.setStatus(HttpServletResponse.SC_OK);
            request.setAttribute("nome", nome);
            request.setAttribute("email", email);
            request.getRequestDispatcher("/sucesso.jsp").forward(request, response);
        }
    }
    
    /**
     * Valida os dados do formulário
     * @param nome Nome informado
     * @param email Email informado
     * @return Mensagem de erro ou null se válido
     */
    private String validarDados(String nome, String email) {
        // Validar nome
        if (nome == null || nome.trim().isEmpty()) {
            return "Nome é obrigatório";
        }
        
        if (nome.trim().length() < 2) {
            return "Nome deve ter no mínimo 2 caracteres";
        }
        
        // Validar email
        if (email == null || email.trim().isEmpty()) {
            return "Email é obrigatório";
        }
        
        if (!pattern.matcher(email.trim()).matches()) {
            return "Email deve ter um formato válido";
        }
        
        return null; // Dados válidos
    }
}
