/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package DAO;
import java.sql.*;
import util.ConectaBD;
/**
 *
 * @author alunocmc
 */
public class EditarDAO {
    
    public EditarDAO(){
        
    }
    
    Connection conexao;
    PreparedStatement sql;
    
    public boolean Editar(String nm,String mail, int r1, int r2, int r3, int r4, int r5, int r6, int r7, int r8){
        
        try{
            conexao=ConectaBD.conectar();
            sql=conexao.prepareStatement("update pesquisa set email=?,R1=?,R2=?,R3=?,R4=?,R5=?,R6=?,R7=?,R8=? where nome=?");
            sql.setString(1, mail);
            sql.setInt(2, r1);
            sql.setInt(3, r2);
            sql.setInt(4, r3);
            sql.setInt(5, r4);
            sql.setInt(6, r5);
            sql.setInt(7, r6);
            sql.setInt(8, r7);
            sql.setInt(9, r8);
            sql.setString(10, nm);
            int verifica=sql.executeUpdate();
            return verifica>0;   
        }
        catch(Exception e){
            System.out.println("Erro: "+e);
            return false;
        }
    }
    
    
}
