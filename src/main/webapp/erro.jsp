<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Erro - Dados Inválidos</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            max-width: 600px;
            margin: 50px auto;
            padding: 20px;
            background-color: #f5f5f5;
        }
        
        .container {
            background-color: white;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            text-align: center;
        }
        
        .error-icon {
            font-size: 48px;
            color: #dc3545;
            margin-bottom: 20px;
        }
        
        h1 {
            color: #dc3545;
            margin-bottom: 20px;
        }
        
        .error-message {
            background-color: #f8d7da;
            border: 1px solid #f5c6cb;
            border-radius: 4px;
            padding: 20px;
            margin: 20px 0;
            color: #721c24;
        }
        
        .submitted-data {
            background-color: #f8f9fa;
            border-radius: 4px;
            padding: 15px;
            margin: 20px 0;
            text-align: left;
        }
        
        .submitted-data strong {
            color: #333;
        }
        
        .btn-voltar {
            background-color: #6c757d;
            color: white;
            padding: 12px 30px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 16px;
            text-decoration: none;
            display: inline-block;
            margin-top: 20px;
        }
        
        .btn-voltar:hover {
            background-color: #545b62;
            text-decoration: none;
            color: white;
        }
        
        .status-code {
            font-size: 12px;
            color: #666;
            margin-top: 20px;
        }
        
        .requirements {
            background-color: #fff3cd;
            border: 1px solid #ffeaa7;
            border-radius: 4px;
            padding: 15px;
            margin: 20px 0;
            color: #856404;
            text-align: left;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="error-icon">✗</div>
        
        <h1>Erro na Validação</h1>
        
        <div class="error-message">
            <strong>Dados inválidos:</strong><br>
            <%= request.getAttribute("mensagemErro") %>
        </div>
        
        <% if (request.getAttribute("nome") != null || request.getAttribute("email") != null) { %>
        <div class="submitted-data">
            <strong>Dados enviados:</strong><br>
            <strong>Nome:</strong> <%= request.getAttribute("nome") != null ? request.getAttribute("nome") : "(vazio)" %><br>
            <strong>Email:</strong> <%= request.getAttribute("email") != null ? request.getAttribute("email") : "(vazio)" %>
        </div>
        <% } %>
        
        <div class="requirements">
            <strong>Requisitos:</strong><br>
            • Nome: obrigatório, mínimo 2 caracteres<br>
            • Email: obrigatório, formato válido (exemplo@dominio.com)
        </div>
        
        <a href="<%= request.getContextPath() %>/index.html" class="btn-voltar">
            Voltar ao Formulário
        </a>
        
        <div class="status-code">
            Status HTTP: 400 Bad Request
        </div>
    </div>
</body>
</html>
