<%-- 
    Document   : excluircliente
    Created on : 19 de nov. de 2025, 10:45:55
    Author     : alunocmc
--%>
<%@page import="DAO.ExcluirDAO"%>
<%@page import="util.Html"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    request.setCharacterEncoding("UTF-8");
    String nome=request.getParameter("nome");
    if (nome == null) {   
        response.sendRedirect("Listar.jsp");
        return;
    }
    boolean falhou = false;
    
    if (request.getMethod().equalsIgnoreCase("POST")) {
        ExcluirDAO excluir = new ExcluirDAO();
        boolean excluiu = false;
        try {
            excluiu = excluir.Excluir(nome);
        } catch (Exception e) {
            System.out.println("Erro ao excluir: " + e);
        }
        if (excluiu == true){
            response.sendRedirect("Listar.jsp");
            return;
        }
        falhou = true;
    }
    String enc = java.net.URLEncoder.encode(nome, "UTF-8");
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Excluir Registro</title>
        <link rel="stylesheet" href="css/style.css">
    </head>
    <body>
        <header class="topo">
            <nav>
                <a href="index.html">Início</a>
                <a href="Desafio.html" aria-current="page">Desafio</a>
            </nav>
        </header>
        <div class="confirmar">
        <% if (falhou) { %>
            <p class="rotulo">falha na exclusão</p>
            <h1>Não foi possível excluir</h1>
            <p class="alerta">A pesquisa não existe mais ou o banco de dados está indisponível.</p>
            <a href="Listar.jsp">Voltar</a>
        <% } else { %>
            <p class="rotulo">confirmação</p>
            <h1>Excluir pesquisa?</h1>
            <p>Você vai excluir a pesquisa de <strong><%= Html.escapar(nome) %></strong>. Essa ação não pode ser desfeita.</p>
            <form method="post" action="excluirpesquisa.jsp">
                <input type="hidden" name="nome" value="<%= Html.escapar(nome) %>">
                <button type="submit" class="perigo">SIM, EXCLUIR</button>
            </form>
            <a href="Listar.jsp?nome=<%= enc %>">Cancelar</a>
        <% } %>
        </div>
    </body>
</html>
