import Connection.DbConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.util.Properties;
import javax.mail.Message;
import javax.mail.MessagingException;
import javax.mail.PasswordAuthentication;
import javax.mail.Session;
import javax.mail.Transport;
import javax.mail.internet.InternetAddress;
import javax.mail.internet.MimeMessage;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/update_sts")
public class update_sts extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String book_id = request.getParameter("book_id");
        String Service_Status = request.getParameter("Service_Status");
        String User_Name = request.getParameter("User_Name");
        String User_email = request.getParameter("User_email");
        String Seller_oName = request.getParameter("Seller_oName");
        String User_address = request.getParameter("User_address");
        String Product_Name = request.getParameter("Product_Name");

        // Input validation
        if (book_id == null || Service_Status == null || User_email == null ||
            book_id.trim().isEmpty() || Service_Status.trim().isEmpty() || User_email.trim().isEmpty()) {
            response.sendRedirect("View_ServiceMan.jsp?error=invalid_input");
            return;
        }

        // Debugging: Print values to verify input
        System.out.println("book_id: " + book_id);
        System.out.println("Service_Status: " + Service_Status);
        System.out.println("User_Name: " + User_Name);
        System.out.println("User_email: " + User_email);
        System.out.println("Seller_oName: " + Seller_oName);
        System.out.println("User_address: " + User_address);
        System.out.println("Product_Name: " + Product_Name);

        Connection conn = null;
        PreparedStatement ps = null;

        try {
            // Establish database connection
            DbConnection db = new DbConnection();
            conn = db.getConnection();
            if (conn == null) {
                response.sendRedirect("view_allocateproduct.jsp?error=db_connection_failed");
                return;
            }

            // Step 1: Update the service status in the database
            String query = "UPDATE booked_product SET Service_Status=? WHERE book_id=?";
            ps = conn.prepareStatement(query);
            ps.setString(1, Service_Status);
            ps.setString(2, book_id);

            int rowsUpdated = ps.executeUpdate();
            if (rowsUpdated > 0) {
                // Step 2: Send email notification
                boolean emailSent = sendEmailNotification(User_email, Product_Name, User_Name, User_address, Service_Status);

                if (emailSent) {
                    response.sendRedirect("view_allocateproduct.jsp?success=status_updated");
                } else {
                    response.sendRedirect("view_allocateproduct.jsp?error=email_failed");
                }
            } else {
                response.sendRedirect("view_allocateproduct.jsp?error=invalid_bs_id");
            }
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect("view_allocateproduct.jsp?error=sql_exception");
        } finally {
            try {
                if (ps != null) ps.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }

    // Method to send an email notification
// Method to send an email notification
private boolean sendEmailNotification(String User_email, String Product_Name, String User_Name, String User_address, String Service_Status) {
    String subject = "Order Tracking Update: " + Service_Status;
    
    String messageBody = "<html><body>"
            + "<h3>Dear " + User_Name + ",</h3>"
            + "<p>Your order for <strong>" + Product_Name + "</strong> is now <strong>" + Service_Status + "</strong>.</p>"
            + "<p>" + (Service_Status.equalsIgnoreCase("Pending") 
                ? "Your order is currently being processed and will be shipped soon. We will notify you once it's out for delivery."
                : "Your order has been successfully delivered to your address. Thank you for shopping with us!") + "</p>"
            + "<h4>Order Details:</h4>"
            + "<ul>"
            + "<li><strong>Product Name:</strong> " + Product_Name + "</li>"
            + "<li><strong>Delivery Address:</strong> " + User_address + "</li>"
            + "</ul>"
            + "<p>For any queries, please contact our support team.</p>"
            + "<br><p><strong>Best regards,</strong><br>Online Store Team</p>"
            + "</body></html>";

    // Email Configuration
    Properties properties = new Properties();
    properties.put("mail.smtp.host", "smtp.gmail.com");
    properties.put("mail.smtp.port", "587");
    properties.put("mail.smtp.auth", "true");
    properties.put("mail.smtp.starttls.enable", "true");

    // Secure email credentials from environment variables
    final String username = System.getenv("javatrios07@gmail.com"); 
    final String password = System.getenv("ncwbjzphrjztfupn"); 

    if (username == null || password == null) {
        System.out.println("Email credentials are missing. Set EMAIL_USER and EMAIL_PASS.");
        return false;
    }

    Session session = Session.getInstance(properties, new javax.mail.Authenticator() {
        protected PasswordAuthentication getPasswordAuthentication() {
            return new PasswordAuthentication(username, password);
        }
    });

    try {
        Message message = new MimeMessage(session);
        message.setFrom(new InternetAddress(username));
        message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(User_email));
        message.setSubject(subject);
        
        // Set email content as HTML
        message.setContent(messageBody, "text/html");

        Transport.send(message);
        System.out.println("Tracking update email sent successfully to: " + User_email);
        return true;
    } catch (MessagingException e) {
        e.printStackTrace();
        System.out.println("Email sending failed: " + e.getMessage());
        return false;
    }
}

}
