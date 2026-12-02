<%-- 
    Document   : Pesquisa
    Created on : 6 de nov. de 2025, 09:54:23
    Author     : alunocmc
--%>
<%@page import="DAO.InserirDAO"%>
<%@page import="model.PesquisaBean"%>
<%@page import="model.Gabarito"%>
<%@page import="util.Html"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    request.setCharacterEncoding("UTF-8"); // acentos no nome/email
    if (request.getParameter("nome") == null) {   // abriu a página sem passar pelo formulário
        response.sendRedirect("Cadastro.html");
        return;
    }
    // buscando os dados do formulário
    String nome=request.getParameter("nome");
    String email=request.getParameter("email");
    int r1=Integer.parseInt(request.getParameter("r1"));
    int r2=Integer.parseInt(request.getParameter("r2"));
    int r3=Integer.parseInt(request.getParameter("r3"));
    int r4=Integer.parseInt(request.getParameter("r4"));
    int r5=Integer.parseInt(request.getParameter("r5"));
    int r6=Integer.parseInt(request.getParameter("r6"));
    int r7=Integer.parseInt(request.getParameter("r7"));
    int r8=Integer.parseInt(request.getParameter("r8"));
    // criando a instância da classe modelo
    PesquisaBean pesq = new PesquisaBean();
    // encapsulando
    pesq.setNome(nome);
    pesq.setEmail(email);
    pesq.setR1(r1);
    pesq.setR2(r2);
    pesq.setR3(r3);
    pesq.setR4(r4);
    pesq.setR5(r5);
    pesq.setR6(r6);
    pesq.setR7(r7);
    pesq.setR8(r8);
    InserirDAO pesquisa = new InserirDAO();
    boolean cadastrou = false;
    try {
        cadastrou = pesquisa.Inserir(pesq);
    } catch (Exception e) {
        System.out.println("Erro ao cadastrar: " + e);   // banco fora do ar, por exemplo
    }
    // nota do usuário e página para onde ele será levado
    int acertos = Gabarito.contarAcertos(new int[]{r1, r2, r3, r4, r5, r6, r7, r8});
    String destino = "Listar.jsp?nome=" + java.net.URLEncoder.encode(nome, "UTF-8");
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <% if (cadastrou) { %>
        <meta http-equiv="refresh" content="6;url=<%= destino %>">
        <% } %>
        <title>Resultado do Desafio</title>
        <link rel="stylesheet" href="css/style.css">
    </head>
    <body>
        <% if (cadastrou) { %>
        <div class="concluido nivel-<%= Gabarito.nivel(acertos) %>">
            <p class="rotulo">agente: <%= Html.escapar(nome) %></p>
            <h1>Desafio concluído</h1>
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
        <p class="rotulo">falha no cadastro</p>
        <h1>Não foi possível cadastrar</h1>
        <p class="alerta">Já existe uma pesquisa com esse nome ou o banco de dados está indisponível.
        Se esse nome é seu, abra a listagem e use <strong>Refazer desafio</strong>.</p>
        <a href="Cadastro.html">Voltar ao formulário</a>
        <a href="Listar.jsp">Ver pesquisas cadastradas</a>
        <% } %>
    </body>
</html>
