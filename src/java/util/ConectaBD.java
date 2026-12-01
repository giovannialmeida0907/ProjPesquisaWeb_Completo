
package util;

import java.sql.*;


public class ConectaBD {
    
 
    private static final String URL = "jdbc:mysql://localhost:3306/pesquisabd"
            + "?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC"
            + "&useUnicode=true&characterEncoding=UTF-8";
    private static final String USUARIO = "root";
    private static final String SENHA = "";
    
     public static Connection conectar() throws ClassNotFoundException{
        Connection conexao=null;
        try{
            Class.forName("com.mysql.jdbc.Driver");                 
            conexao = DriverManager.getConnection(URL, USUARIO, SENHA);
            return conexao;
        }catch( SQLException ex){
            System.out.println("error: " + ex);
        }
        return conexao;
    }
    
}
