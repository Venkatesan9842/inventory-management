/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */

import Connection.DbConnection;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;



@WebServlet("/Delete_Service_Account1")
public class Delete_Service_Account1 extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
         HttpSession session = request.getSession(true);
        String accountId = request.getParameter("SA_ID");

        // Assuming you have a DAO class to interact with the database
        DbConnection db = new DbConnection();
        boolean Deleted = false;

        try {
            Deleted = db.ExecuteUpdate("DELETE FROM seller_add_account WHERE SA_ID = '" + accountId + "'");
        } catch (Exception e) {
            e.printStackTrace();
        }

        if (Deleted) {
             session.setAttribute("msg", "Your Card Deleted Successfully!!");
            response.sendRedirect("view_sellereaccount.jsp"); // Redirect back to account view after deletion
        } else {
            response.getWriter().write("Failed to delete card.");
        }
    }
}
