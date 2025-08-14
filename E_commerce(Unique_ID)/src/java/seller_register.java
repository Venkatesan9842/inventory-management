import java.io.*;
import java.sql.*;
import java.util.*;
import javax.mail.*;
import javax.mail.internet.*;
import javax.activation.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import org.apache.commons.fileupload.*;
import org.apache.commons.fileupload.disk.*;
import org.apache.commons.fileupload.servlet.*;

@WebServlet(urlPatterns = {"/seller_register"})
public class seller_register extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();
        HttpSession session = request.getSession(true);

        String S_Name = "", S_email = "", password = "", confirm_password = "", phone = "", dob = "", gender = "", address = "";
        String saveFile = "";
        byte[] data = null;
        String fileName = null;

        try {
            DiskFileItemFactory factory = new DiskFileItemFactory();
            factory.setSizeThreshold(4012);
            ServletFileUpload upload = new ServletFileUpload(factory);
            List<FileItem> items = upload.parseRequest(request);
            
            for (FileItem item : items) {
                if (item.isFormField()) {
                    switch (item.getFieldName()) {
                        case "S_Name": S_Name = item.getString(); break;
                        case "S_email": S_email = item.getString(); break;
                        case "password": password = item.getString(); break;
                        case "confirm_password": confirm_password = item.getString(); break;
                        case "phone": phone = item.getString(); break;
                        case "dob": dob = item.getString(); break;
                        case "gender": gender = item.getString(); break;
                        case "address": address = item.getString(); break;
                    }
                } else {
                    data = item.get();
                    fileName = item.getName();
                }
            }

            String path1 = request.getSession().getServletContext().getRealPath("/");
            String filePath = path1 + File.separator + fileName;
            FileOutputStream fileOut = new FileOutputStream(new File(filePath));
            fileOut.write(data);
            fileOut.close();

            File imageFile = new File(filePath);
            FileInputStream fis = new FileInputStream(imageFile);

            Class.forName("com.mysql.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/fake", "root", "admin");

            Statement st = con.createStatement();
            ResultSet rs = st.executeQuery("SELECT * FROM seller_register WHERE S_email='" + S_email + "'");

            if (rs.next()) {
                session.setAttribute("msg", "Email already exists.");
                response.sendRedirect("seller_register.jsp");
            } else {
                // Generate 6-digit verification code
                String verificationCode = String.format("%06d", new Random().nextInt(999999));

                PreparedStatement pst = con.prepareStatement(
                    "INSERT INTO seller_register (S_Name, S_email, password, confirm_password, phone, dob, gender, address, image, sts, verification_code) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)"
                );

                pst.setString(1, S_Name);
                pst.setString(2, S_email);
                pst.setString(3, password);
                pst.setString(4, confirm_password);
                pst.setString(5, phone);
                pst.setString(6, dob);
                pst.setString(7, gender);
                pst.setString(8, address);
                pst.setBinaryStream(9, fis, (int) imageFile.length());
                pst.setString(10, "NO");
                pst.setString(11, verificationCode);

                int i = pst.executeUpdate();

                if (i > 0) {
                    sendEmail(S_email, verificationCode);
                    session.setAttribute("msg", "Registration successful. Verification code sent to your email.");
                    response.sendRedirect("seller_login.jsp");
                } else {
                    session.setAttribute("msg", "Registration failed.");
                    response.sendRedirect("seller_register.jsp");
                }
            }

            rs.close();
            st.close();
            con.close();
        } catch (Exception e) {
            out.println("Error: " + e.getMessage());
        } finally {
            out.close();
        }
    }

    private void sendEmail(String recipientEmail, String code) throws MessagingException {
        final String senderEmail = "quickcart@gmail.com";     // update this
        final String senderPassword = "ncwbjzphrjztfupn";     // update this (use app password for Gmail)

        Properties props = new Properties();
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");
        props.put("mail.smtp.host", "smtp.gmail.com");
        props.put("mail.smtp.port", "587");

        Session session = Session.getInstance(props,
            new javax.mail.Authenticator() {
                protected PasswordAuthentication getPasswordAuthentication() {
                    return new PasswordAuthentication(senderEmail, senderPassword);
                }
            });

        Message message = new MimeMessage(session);
        message.setFrom(new InternetAddress(senderEmail));
        message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(recipientEmail));
        message.setSubject("Your Seller Verification Code");
        message.setText("Dear Seller,\n\nYour Verification code is: " + code + "\n\nThanks.");

        Transport.send(message);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }
    @Override
    public String getServletInfo() {
        return "Seller Register Servlet";
    }
}
