import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import Connection.DbConnection;
import javax.servlet.http.HttpSession;

@WebServlet("/Service_Default")
public class Service_Default extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
         HttpSession session = request.getSession(true);
        String accountId = request.getParameter("SA_ID");
        Integer userId = (Integer) request.getSession().getAttribute("U_Id"); // Assuming session stores the VOR_Id

        try {
            DbConnection db = new DbConnection();
            Connection conn = db.getConnection(); // Assuming you have a method to get the connection

            // First, set STS to 'NO' for all other accounts of this user
            String resetSTSQuery = "UPDATE seller_add_account SET Sts = 'NO' WHERE S_ID = ?";
            PreparedStatement resetPstmt = conn.prepareStatement(resetSTSQuery);
            resetPstmt.setInt(1, userId);
            resetPstmt.executeUpdate();
            resetPstmt.close();

            // Then, set STS to 'YES' for the selected account
            String updateSTSQuery = "UPDATE seller_add_account SET Sts = 'YES' WHERE SA_ID = ?";
            PreparedStatement updatePstmt = conn.prepareStatement(updateSTSQuery);
            updatePstmt.setString(1, accountId);
            updatePstmt.executeUpdate();
            updatePstmt.close();

            conn.close();
            session.setAttribute("msg", "This Card Changed as your Primary Card");
            response.sendRedirect("view_selleraccount.jsp"); // Redirect to a success page or back to the original page
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("erroer.jsp"); // Redirect to an error page if something goes wrong
        }
    }
}
