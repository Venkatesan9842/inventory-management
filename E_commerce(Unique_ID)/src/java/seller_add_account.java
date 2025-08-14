/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */

import Connection.DbConnection;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.Iterator;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;
import org.apache.commons.fileupload.FileItem;
import org.apache.commons.fileupload.FileUploadException;
import org.apache.commons.fileupload.disk.DiskFileItemFactory;
import org.apache.commons.fileupload.servlet.ServletFileUpload;
import java.util.logging.Level;
import java.util.logging.Logger;
/**
 *
 * @author Admin1
 */
@WebServlet(urlPatterns = {"/seller_add_account"})
public class seller_add_account extends HttpServlet {

    /**
     * Processes requests for both HTTP
     * <code>GET</code> and
     * <code>POST</code> methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
   protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();
        HttpSession session=request.getSession(true);
         try {
              
            String  S_Name="",S_email="",phone="",address="",B_Name="", AC_NO="", IFSC="",PIN_NO="",country="",S_ID="";
                   String saveFile="";
           // String contentType = request.getContentType();
            // Create a factory for disk-based file items
            DiskFileItemFactory factory = new DiskFileItemFactory();

// Set factory constraints
            factory.setSizeThreshold(4012);
//factory.setRepository("c:");

// Create a new file upload handler
            ServletFileUpload upload = new ServletFileUpload(factory);

// Set overall request size constraint
            //upload.setSizeMax(10024);

// Parse the request
            List items = null;
            try {
                items = upload.parseRequest(request);
            } catch (FileUploadException e) {
                e.printStackTrace();
            }
            byte[] data = null;
            String fileName = null;
// Process the uploaded items
            Iterator iter = items.iterator();
            while (iter.hasNext()) {
                FileItem item = (FileItem) iter.next();

                if (item.isFormField()) {
                    //processFormField(item);

                    String name = item.getFieldName();
                    String value = item.getString();
                     

                    if (name.equalsIgnoreCase("S_Name")) {
                        S_Name = value;
                        System.out.println("S_Name" + S_Name);
                    } 
                    
                  else  if (name.equalsIgnoreCase("S_email")) {
                        S_email = value;
                        System.out.println("S_email" + S_email);
                    } 
                  
                  else  if (name.equalsIgnoreCase("phone")) {
                        phone = value;
                        System.out.println("phone" + phone);
                    }
                  else  if (name.equalsIgnoreCase("address")) {
                        address = value;
                        System.out.println("address" + address);
                    }
                  
                  else  if (name.equalsIgnoreCase("B_Name")) {
                        B_Name = value;
                        System.out.println("B_Name" + B_Name);
                    }
                  else  if (name.equalsIgnoreCase("AC_NO")) {
                        AC_NO = value;
                        System.out.println("AC_NO" + AC_NO);
                    }
                  else  if (name.equalsIgnoreCase("IFSC")) {
                        IFSC = value;
                        System.out.println("IFSC" + IFSC);
                    }
                  else  if (name.equalsIgnoreCase("PIN_NO")) {
                        PIN_NO = value;
                        System.out.println("PIN_NO" + PIN_NO);
                    }
                  else if(name.equalsIgnoreCase("country")) {
                  country = value;
                  System.out.println("country" + country);
                  }
                  else if(name.equalsIgnoreCase("S_ID")) {
                  S_ID = value;
                  System.out.println("S_ID" + S_ID);
                  }
                    else {
                        System.out.println("ERROR");
                    }
                } else {
                    data = item.get();
                    fileName = item.getName();
                }
            }
            
        /////////////////////////////////////////////////////////

FileInputStream fis11 = null;
File image1 = null;
//FileInputStream fis11 = null;
File image11 = null;
	Connection con7=null;
	PreparedStatement st7=null;
      
       
PreparedStatement st11=null;

     Class.forName("com.mysql.jdbc.Driver");
     con7 = DriverManager.getConnection("jdbc:mysql://localhost:3306/fake","root","admin");
     
String query="Select * from seller_add_account where AC_NO='"+AC_NO+"'";
System.out.println(query);
            Statement st=con7.createStatement();
ResultSet rs=st.executeQuery(query);

if(rs.next())
{
    
   session.setAttribute("msg","Already exist Please Check Values");
      response.sendRedirect("farmer_account.jsp");  
}
else
{
       
       st7 =con7.prepareStatement( "INSERT INTO seller_add_account (SA_ID, S_Name, S_email, phone, address, country, B_Name, AC_NO, IFSC, PIN_NO, Amount,S_ID,Sts) VALUES (?,?,?,?,?,?,?,?,?,?, '10000',?,'NO')");
st7.setInt(1,0);
st7.setString(2,S_Name);
st7.setString(3,S_email);
st7.setString(4,phone);
st7.setString(5,address);
st7.setString(7,B_Name);
st7.setString(8,AC_NO);
st7.setString(9,IFSC);
st7.setString(10,PIN_NO);
st7.setString(6,country);
st7.setString(11, S_ID);

      int i =st7.executeUpdate();
      session.setAttribute("msg","Successfully Account Details Added ");
      response.sendRedirect("seller_add_account.jsp");
}   
      
        }
        catch(Exception e)
        {
       out.println(e);
        }
        finally {            
            out.close();
        }
    }
    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP
     * <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP
     * <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>
}
