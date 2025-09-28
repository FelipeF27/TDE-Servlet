<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sucesso - Saudação Enviada</title>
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
        
        .success-icon {
            font-size: 48px;
            color: #4CAF50;
            margin-bottom: 20px;
        }
        
        h1 {
            color: #4CAF50;
            margin-bottom: 20px;
        }
        
        .success-message {
            background-color: #d4edda;
            border: 1px solid #c3e6cb;
            border-radius: 4px;
            padding: 20px;
            margin: 20px 0;
            color: #155724;
        }
        
        .user-info {
            background-color: #f8f9fa;
            border-radius: 4px;
            padding: 15px;
            margin: 20px 0;
            text-align: left;
        }
        
        .user-info strong {
            color: #333;
        }
        
        .btn-voltar {
            background-color: #007bff;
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
            background-color: #0056b3;
            text-decoration: none;
            color: white;
        }
        
        .status-code {
            font-size: 12px;
            color: #666;
            margin-top: 20px;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="success-icon">✓</div>
        
        <h1>Saudação Enviada com Sucesso!</h1>
        
        <div class="success-message">
            <strong>Olá, <%= request.getAttribute("nome") %>!</strong><br>
            Sua saudação foi processada com sucesso. Ficamos felizes em conhecê-lo(a)!
        </div>
        
        <div class="user-info">
            <strong>Dados recebidos:</strong><br>
            <strong>Nome:</strong> <%= request.getAttribute("nome") %><br>
            <strong>Email:</strong> <%= request.getAttribute("email") %>
        </div>
        
        <a href="<%= request.getContextPath() %>/index.html" class="btn-voltar">
            Voltar ao Formulário
        </a>
        
        <div class="status-code">
            Status HTTP: 200 OK
        </div>
    </div>
</body>
</html>
