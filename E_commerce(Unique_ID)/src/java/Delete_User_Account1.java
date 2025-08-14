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



@WebServlet("/Delete_User_Account1")
public class Delete_User_Account1 extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
         HttpSession session = request.getSession(true);
        String accountId = request.getParameter("A_id");

        // Assuming you have a DAO class to interact with the database
        DbConnection db = new DbConnection();
        boolean Deleted = false;

        try {
            Deleted = db.ExecuteUpdate("DELETE FROM add_account WHERE A_id = '" + accountId + "'");
        } catch (Exception e) {
            e.printStackTrace();
        }

        if (Deleted) {
             session.setAttribute("msg", "Your Card Deleted Successfully!!");
            response.sendRedirect("view_useraccount.jsp"); // Redirect back to account view after deletion
        } else {
            response.getWriter().write("Failed to delete card.");
        }
    }
}
