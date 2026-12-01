<%-- 
    Document   : editarcliente
    Created on : 19 de nov. de 2025, 10:45:36
    Author     : alunocmc
--%>

<%@page import="util.ConectaBD"%>
<%@page import="util.Html"%>
<%@page import="model.Gabarito"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Refazer Desafio</title>
        <link rel="stylesheet" href="css/style.css">
    </head>
    <body>
        <header class="topo">
            <nav>
                <a href="index.html">Início</a>
                <a href="Desafio.html" aria-current="page">Desafio</a>
            </nav>
        </header>
        <% String nom = request.getParameter("nome");
        String email="";
        boolean achou=false;
        try{
           PreparedStatement sql;
           ResultSet lista;
           Connection conexao;
           conexao=ConectaBD.conectar();
           sql=conexao.prepareStatement("select * from pesquisa where nome=?");
           sql.setString(1, nom);
           lista=sql.executeQuery();
           if (lista.next()){
              nom=lista.getString("nome");
              email=lista.getString("email");
              achou=true;
           }
           conexao.close();
        }
        catch(Exception e){
            out.println("erro"+Html.escapar(String.valueOf(e)));
        }
        if (achou){
            String enc = java.net.URLEncoder.encode(nom, "UTF-8");
        %>
        <p class="rotulo">agente: <%= Html.escapar(nom) %></p>
        <h1>Refazer desafio</h1>
        <form method="post" action="editarpesq.jsp">
            <label>Nome: <input type="text" name="nome" value="<%= Html.escapar(nom) %>" readonly></label><p>
            <label>Email: <input type="text" name="em" value="<%= Html.escapar(email) %>" required></label><p>
            <% for (int q = 0; q < Gabarito.total(); q++){ %>
            <div class="questao">
                <%= q + 1 %>. <%= Html.escapar(Gabarito.ENUNCIADOS[q]) %> <br>
                <% for (int a = 1; a <= 4; a++){ %>
                <label><input type="radio" name="r<%= q + 1 %>" value="<%= a %>" required> <%= Html.escapar(Gabarito.ALTERNATIVAS[q][a - 1]) %></label><br>
                <% } %>
            </div>
            <% } %>
            <button type="submit" >ENVIAR RESPOSTAS</button><p>
            
            <a href="Listar.jsp?nome=<%= enc %>">Cancelar</a>
        </form>
        <% } else { %>
        <p class="rotulo">pesquisa não encontrada</p>
        <h1>Nada por aqui</h1>
        <p class="alerta">Essa pesquisa não existe mais ou o banco de dados está indisponível.</p>
        <a href="Listar.jsp">Voltar</a>
        <% } %>
    </body>
</html>
