package db_connection;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;

public class db_connection {


         private  Connection con;
    
         public Connection getCon(){
          
             try {
                 
                 Class.forName("com.mysql.cj.jdbc.Driver");
             con = DriverManager.getConnection("jdbc:mysql://localhost:3306/final_project", "root", "root");
                 
                
             } catch (ClassNotFoundException ex) {
                 Logger.getLogger(db_connection.class.getName()).log(Level.SEVERE, null, ex);
             } catch (SQLException ex) {
                 Logger.getLogger(db_connection.class.getName()).log(Level.SEVERE, null, ex);
             }
             
             
              return con;
         }

       public void setCon(Connection con){
           
           this.con = con;
       }
}
