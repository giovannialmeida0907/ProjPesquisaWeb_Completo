<%-- 
    Document   : editarpesq
    Created on : 27 de nov. de 2025, 09:20:38
    Author     : alunocmc
--%>
<%@page import="DAO.EditarDAO"%>
<%@page import="model.Gabarito"%>
<%@page import="util.Html"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    request.setCharacterEncoding("UTF-8"); 
    if (request.getParameter("nome") == null) {   
        response.sendRedirect("Listar.jsp");
        return;
    }
    String nome=request.getParameter("nome");
    String mail = request.getParameter("em");
    int pg1=Integer.parseInt(request.getParameter("r1"));
    int pg2=Integer.parseInt(request.getParameter("r2"));
    int pg3=Integer.parseInt(request.getParameter("r3"));
    int pg4=Integer.parseInt(request.getParameter("r4"));
    int pg5=Integer.parseInt(request.getParameter("r5"));
    int pg6=Integer.parseInt(request.getParameter("r6"));
    int pg7=Integer.parseInt(request.getParameter("r7"));
    int pg8=Integer.parseInt(request.getParameter("r8"));
    EditarDAO edit = new EditarDAO();
    boolean refez = edit.Editar(nome,mail,pg1,pg2,pg3,pg4,pg5,pg6,pg7,pg8);
    
    int acertos = Gabarito.contarAcertos(new int[]{pg1, pg2, pg3, pg4, pg5, pg6, pg7, pg8});
    String destino = "Listar.jsp?nome=" + java.net.URLEncoder.encode(nome, "UTF-8");
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <% if (refez) { %>
        <meta http-equiv="refresh" content="6;url=<%= destino %>">
        <% } %>
        <title>Resultado do Desafio</title>
        <link rel="stylesheet" href="css/style.css">
    </head>
    <body>
        <header class="topo">
            <nav>
                <a href="index.html">Início</a>
                <a href="Desafio.html" aria-current="page">Desafio</a>
            </nav>
        </header>
        <% if (refez) { %>
        <div class="concluido nivel-<%= Gabarito.nivel(acertos) %>">
            <p class="rotulo">agente: <%= Html.escapar(nome) %></p>
            <h1>Desafio refeito</h1>
            <div class="anel" style="--pct:<%= Gabarito.percentual(acertos) %>">
                <span><%= Gabarito.formatarNota(acertos) %></span>
                <small>de 10</small>
            </div>
            <p class="placar"><%= acertos %> de <%= Gabarito.total() %> acertos</p>
            <p><%= Gabarito.mensagem(acertos) %></p>
            <div class="contagem"></div>
            <p class="dica">Levando você para a listagem em instantes...</p>
            <a href="<%= destino %>">Ver minhas respostas agora</a>
        </div>
        <% } else { %>
        <p class="rotulo">falha ao refazer</p>
        <h1>Não foi possível salvar</h1>
        <p class="alerta">A pesquisa não existe mais ou o banco de dados está indisponível.</p>
        <a href="Listar.jsp">Voltar</a>
        <% } %>
    </body>
</html>
