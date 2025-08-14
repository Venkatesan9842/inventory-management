import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.util.logging.Level;
import java.util.logging.Logger;


@WebServlet(urlPatterns = {"/allocate_person"})
public class allocate_person extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();
        HttpSession session = request.getSession(true);

        Connection con7 = null;
        PreparedStatement st7 = null;

        try {
            String delivery_aadhar = "", delivery_name = "", book_id = "",D_address="";

            // Retrieve form fields
            delivery_aadhar = request.getParameter("delivery_email");
            delivery_name = request.getParameter("delivery_name");
            D_address = request.getParameter("D_address");
            book_id = request.getParameter("book_id");  // Set unique_id from request

            // Validate input fields
            if (delivery_aadhar == null || delivery_name == null || D_address == null || delivery_aadhar.isEmpty() || delivery_name.isEmpty() || D_address.isEmpty() || book_id == null || book_id.isEmpty()) {
                session.setAttribute("msg", "Mail, Name, and Unique ID are required fields.");
                response.sendRedirect("error.jsp"); // Redirect to error page
                return;
            }

            // Database connection
            Class.forName("com.mysql.jdbc.Driver");
            con7 = DriverManager.getConnection("jdbc:mysql://localhost:3306/fake", "root", "admin");

            // Step 7: Update delivery details
            String updatests = "UPDATE booked_product SET delivery_email = ?, delivery_name = ? , D_address=?,sts3 ='YES' WHERE book_id = ?";
            st7 = con7.prepareStatement(updatests);
            st7.setString(1, delivery_aadhar);
            st7.setString(2, delivery_name);
             st7.setString(3, D_address);
            st7.setString(4, book_id);

            int i = st7.executeUpdate();

            if (i > 0) {
                session.setAttribute("msg", "Successfully allocated delivery person.");
                response.sendRedirect("Allocate_deliveryperson.jsp");
            } else {
                session.setAttribute("msg", "Failed to allocate delivery person.");
                response.sendRedirect("error.jsp");
            }

        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("msg", "An error occurred: " + e.getMessage());
            response.sendRedirect("error.jsp");
        } finally {
            try {
                if (st7 != null) st7.close();
                if (con7 != null) con7.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
            out.close();
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            processRequest(request, response);
        } catch (Exception ex) {
            Logger.getLogger(allocate_person.class.getName()).log(Level.SEVERE, null, ex);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            
            
            processRequest(request, response);
        } catch (Exception ex) {
            Logger.getLogger(allocate_person.class.getName()).log(Level.SEVERE, null, ex);
        }
    }

    @Override
    public String getServletInfo() {
        return "Servlet to allocate a delivery person based on provided Aadhaar number and unique ID.";
    }
}
