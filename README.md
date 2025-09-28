# Projeto Servlet de Saudação

Este projeto tem como **objetivo principal demonstrar a criação de uma aplicação web Java simples utilizando Servlets e JSP, com foco na validação de dados no lado do servidor (server-side validation)**. Ele ilustra como construir um formulário HTML básico para coleta de informações (nome e e-mail), processar esses dados em um Servlet, aplicar regras de validação e, em seguida, direcionar o usuário para páginas de sucesso ou erro, dependendo do resultado da validação.

## Funcionalidades

- Formulário HTML (`index.html`) para entrada de nome e e-mail.
- Servlet principal (`/saudacao`) para processar os dados submetidos via POST.
- **Validação server-side robusta**:
    - O campo `nome` é obrigatório e deve conter no mínimo 2 caracteres.
    - O campo `e-mail` é obrigatório e deve seguir um formato de e-mail válido.
- Páginas JSP para feedback ao usuário:
    - `sucesso.jsp`: Exibida quando os dados são válidos (Status HTTP: 200 OK).
    - `erro.jsp`: Exibida quando os dados são inválidos, detalhando o erro (Status HTTP: 400 Bad Request).

## Pré-requisitos

- Java Development Kit (JDK) 11 ou superior.
- Apache Maven 3.6.3 ou superior.
- Um servidor de aplicação compatível com Servlet 4.0 e JSP (ex: Apache Tomcat, Jetty).

## Como Rodar (Usando Jetty Maven Plugin)

O projeto está configurado para ser executado facilmente usando o plugin Jetty do Maven.

1.  **Clone ou baixe o projeto:**
    ```bash
    git clone <URL_DO_SEU_REPOSITORIO>
    cd servlet-project
    ```

2.  **Compile e empacote o projeto:**
    Navegue até o diretório raiz do projeto (`servlet-project`) no terminal e execute:
    ```bash
    mvn clean install
    ```

3.  **Execute a aplicação com Jetty:**
    Ainda no diretório raiz do projeto, execute:
    ```bash
    mvn jetty:run
    ```
    O servidor Jetty será iniciado, e a aplicação estará disponível em `http://localhost:8080/servlet-saudacao`.

4.  **Acesse a aplicação:**
    Abra seu navegador e vá para `http://localhost:8080/servlet-saudacao`.
    Você será redirecionado para `index.html`.

## Como Rodar (Implantando em Tomcat/Jetty Manualmente)

Se você preferir implantar o arquivo WAR em um servidor de aplicação existente (como Tomcat ou Jetty):

1.  **Compile e empacote o projeto:**
    Navegue até o diretório raiz do projeto (`servlet-project`) no terminal e execute:
    ```bash
    mvn clean package
    ```
    Isso criará um arquivo `servlet-saudacao.war` no diretório `target/`.

2.  **Implante o arquivo WAR:**
    Copie o arquivo `servlet-saudacao.war` para o diretório `webapps` da sua instalação do Tomcat ou para o diretório de implantação do seu servidor Jetty.

3.  **Inicie o servidor de aplicação:**
    Certifique-se de que seu servidor Tomcat/Jetty esteja em execução.

4.  **Acesse a aplicação:**
    Abra seu navegador e vá para `http://localhost:8080/servlet-saudacao` (a porta pode variar dependendo da configuração do seu servidor).
