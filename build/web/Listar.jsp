<%-- 
    Document   : Listar
    Created on : 13 de nov. de 2025, 10:24:02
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
        <title>Pesquisa Cadastrada</title>
        <link rel="stylesheet" href="css/style.css">
    </head>
    <body class="largo">
        <div>
           <h1>Listar Pesquisa</h1>
           <%
             // pesquisa selecionada: vem do fim do cadastro ou do botão "Ver respostas"
             String sel = request.getParameter("nome");
             String dono = "";
             if (sel != null && sel.trim().length() > 0){
               try{
                 PreparedStatement sql;
                 ResultSet lista;
                 Connection conexao;
                 conexao=ConectaBD.conectar();
                 sql=conexao.prepareStatement("select * from pesquisa where nome=?");
                 sql.setString(1, sel);
                 lista=sql.executeQuery();
                 boolean achou = lista.next();
                 int[] resp = new int[Gabarito.total()];
                 if (achou){
                    dono = lista.getString("nome");
                    for (int q = 0; q < resp.length; q++){
                        resp[q] = lista.getInt("R" + (q + 1));
                    }
                 }
                 conexao.close();
                 if (achou){
                    int acertos = Gabarito.contarAcertos(resp);
                    String enc = java.net.URLEncoder.encode(dono, "UTF-8");
           %>
           <section class="resultado nivel-<%= Gabarito.nivel(acertos) %>">
               <div class="resumo">
                   <div class="anel" style="--pct:<%= Gabarito.percentual(acertos) %>">
                       <span><%= Gabarito.formatarNota(acertos) %></span>
                       <small>de 10</small>
                   </div>
                   <div>
                       <p class="rotulo">agente: <%= Html.escapar(dono) %></p>
                       <h2><%= acertos %> de <%= Gabarito.total() %> acertos</h2>
                       <p><%= Gabarito.mensagem(acertos) %></p>
                   </div>
               </div>
               <ol class="gabarito">
                   <% for (int q = 0; q < Gabarito.total(); q++){
                        boolean acertou = (resp[q] == Gabarito.CORRETAS[q]); %>
                   <li class="<%= acertou ? "certa" : "errada" %>">
                       <p class="status"><%= acertou ? "&#10004; acertou" : "&#10008; errou" %></p>
                       <p class="enunciado"><%= Html.escapar(Gabarito.ENUNCIADOS[q]) %></p>
                       <ul>
                           <% for (int a = 1; a <= 4; a++){
                                boolean correta = (a == Gabarito.CORRETAS[q]);
                                boolean marcada = (a == resp[q]);
                                String classe = "alt";
                                String tag = "";
                                if (correta && marcada){
                                    classe = "alt correta marcada";
                                    tag = "&#10004; Sua resposta (correta)";
                                }
                                else if (correta){
                                    classe = "alt correta";
                                    tag = "&#10004; Resposta correta";
                                }
                                else if (marcada){
                                    classe = "alt marcada";
                                    tag = "&#10008; Sua resposta";
                                } %>
                           <li class="<%= classe %>"><%= Html.escapar(Gabarito.ALTERNATIVAS[q][a - 1]) %><% if (tag.length() > 0){ %> <span class="tag"><%= tag %></span><% } %></li>
                           <% } %>
                       </ul>
                   </li>
                   <% } %>
               </ol>
               <div class="acoes">
                   <a class="refazer" href="editarpesquisa.jsp?nome=<%= enc %>">Refazer desafio</a>
                   <a class="excluir" href="excluirpesquisa.jsp?nome=<%= enc %>">Excluir pesquisa</a>
               </div>
           </section>
           <%
                 }
                 else{
           %>
           <p class="alerta">Pesquisa não encontrada. Ela pode ter sido excluída.</p>
           <%
                 }
               } catch (Exception e){
                 out.println("<p class='alerta'>Erro: "+ Html.escapar(String.valueOf(e.getMessage()))+ "</p>");
               }
             }
           %>
           <h2 class="subtitulo">Todas as pesquisas</h2>
           <table>
               <thead>
                   <tr>
                       <th>nome</th><!-- comment -->
                       <th>email</th><!-- comment -->
                       <th>acertos</th>
                       <th>nota</th>
                       <th>ações</th>
                   </tr>
               </thead>  
               <tbody>
                   <%
                     int cadastradas = 0;                                  // numero de entrevistados
                     int somaAcertos = 0;                                  // acertos de todos os entrevistados
                     int[][] contagem = new int[Gabarito.total()][5];      // contagem[q][a] = quantos marcaram a alternativa a da questao q+1
                     try{  
                       PreparedStatement sql;
                       ResultSet lista;
                       Connection conexao;
                       conexao=ConectaBD.conectar();
                       sql=conexao.prepareStatement("select * from pesquisa order by nome");
                       lista=sql.executeQuery();
                       while(lista.next()){
                          String nome=lista.getString("nome");
                          String email=lista.getString("email");
                          int[] resp = new int[Gabarito.total()];
                          for (int q = 0; q < resp.length; q++){
                              resp[q] = lista.getInt("R" + (q + 1));
                          }
                          int acertos = Gabarito.contarAcertos(resp);
                          String enc = java.net.URLEncoder.encode(nome, "UTF-8");
                          cadastradas++;
                          somaAcertos += acertos;
                          for (int q = 0; q < resp.length; q++){
                              if (resp[q] >= 1 && resp[q] <= 4){
                                  contagem[q][resp[q]]++;
                              }
                          }
                   %>
                   <tr class="<%= nome.equals(dono) ? "atual" : "" %>">
                       <td><%= Html.escapar(nome) %></td>
                       <td><%= Html.escapar(email) %></td>
                       <td><%= acertos %>/<%= Gabarito.total() %></td>
                       <td><span class="nota <%= Gabarito.nivel(acertos) %>"><%= Gabarito.formatarNota(acertos) %></span></td>
                       <td>
                           <a class="ver" href="Listar.jsp?nome=<%= enc %>">Ver respostas</a>
                           <a class="refazer" href="editarpesquisa.jsp?nome=<%= enc %>">Refazer</a>
                           <a class="excluir" href="excluirpesquisa.jsp?nome=<%= enc %>">Excluir</a>
                       </td>
                   </tr>
                   <%
                       }// fecha o while
                       conexao.close();
                       if (cadastradas == 0){
                         out.println("<tr><td colspan='5'>Nenhuma pesquisa cadastrada ainda.</td></tr>");
                       }
                     } catch (Exception e){
                       out.println("<tr><td colspan='5'>Erro: "+ Html.escapar(String.valueOf(e.getMessage()))+ "</td></tr>");
                     }

                   %>
    
               </tbody>
           </table>

           <section class="relatorio">
               <h2 class="subtitulo">Relatório geral</h2>
               <% if (cadastradas == 0){ %>
               <p class="alerta">Ainda não há respostas para gerar o relatório.</p>
               <% } else {
                    int totalRespostas = cadastradas * Gabarito.total();
                    int aproveitamento = Gabarito.arredondar(somaAcertos, totalRespostas); %>
               <div class="indicadores">
                   <div class="indicador">
                       <span class="valor"><%= cadastradas %></span>
                       <span class="legenda">entrevistados</span>
                   </div>
                   <div class="indicador nivel-<%= Gabarito.nivelPorPercentual(aproveitamento) %>">
                       <span class="valor"><%= Gabarito.formatarDecimal(Gabarito.mediaNota(somaAcertos, cadastradas)) %></span>
                       <span class="legenda">média das notas (0 a 10)</span>
                   </div>
                   <div class="indicador nivel-<%= Gabarito.nivelPorPercentual(aproveitamento) %>">
                       <span class="valor"><%= Gabarito.formatarPercentual(somaAcertos, totalRespostas) %></span>
                       <span class="legenda">aproveitamento geral</span>
                   </div>
               </div>
               <p class="dica">Percentual de entrevistados que marcou cada alternativa (entre parênteses, o número de pessoas). A alternativa correta está em verde.</p>
               <ol class="perguntas">
                   <% for (int q = 0; q < Gabarito.total(); q++){
                        int acertosQ = contagem[q][Gabarito.CORRETAS[q]]; %>
                   <li class="nivel-<%= Gabarito.nivelPorPercentual(Gabarito.arredondar(acertosQ, cadastradas)) %>">
                       <p class="status"><%= Gabarito.formatarPercentual(acertosQ, cadastradas) %> de acerto</p>
                       <p class="enunciado"><%= Html.escapar(Gabarito.ENUNCIADOS[q]) %></p>
                       <ul class="barras">
                           <% for (int a = 1; a <= 4; a++){
                                boolean correta = (a == Gabarito.CORRETAS[q]); %>
                           <li class="barra<%= correta ? " correta" : "" %>">
                               <span class="texto"><%= Html.escapar(Gabarito.ALTERNATIVAS[q][a - 1]) %><% if (correta){ %> <span class="tag">&#10004; correta</span><% } %></span>
                               <span class="valor"><%= Gabarito.formatarPercentual(contagem[q][a], cadastradas) %> (<%= contagem[q][a] %>)</span>
                               <span class="medida"><span class="preenchimento" style="--p:<%= Gabarito.arredondar(contagem[q][a], cadastradas) %>"></span></span>
                           </li>
                           <% } %>
                       </ul>
                   </li>
                   <% } %>
               </ol>
               <% } %>
           </section>

           <a href="Desafio.html">Voltar</a>
        </div>
    </body>
</html>
