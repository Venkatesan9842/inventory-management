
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
import java.sql.SQLException;
import java.util.Iterator;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import org.apache.tomcat.util.http.fileupload.FileItem;
import org.apache.tomcat.util.http.fileupload.FileUploadException;
import org.apache.tomcat.util.http.fileupload.disk.DiskFileItemFactory;
import org.apache.tomcat.util.http.fileupload.servlet.ServletFileUpload;
import org.apache.tomcat.util.http.fileupload.servlet.ServletRequestContext;

@WebServlet(urlPatterns = {"/buy_product"})
public class buy_product extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException, FileUploadException, ClassNotFoundException, SQLException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();
        HttpSession session = request.getSession(true);

        try {
            String product_id = "", S_ID = "", Seller_oName = "", Product_Name = "", Price = "", B_Name = "", IFSC = "",
                    AC_NO = "", A_id = "", Pin = "", u_id = "", User_Name = "", User_address = "", User_email = "", user_total_amount = "", Description = "", User_Mobile = "", seller_ac_no = "", S_address = "";

            DiskFileItemFactory factory = new DiskFileItemFactory();
            factory.setSizeThreshold(4012);

            ServletFileUpload upload = new ServletFileUpload(factory);

            List<FileItem> items = upload.parseRequest(new ServletRequestContext(request));

            Iterator iter = items.iterator();
            while (iter.hasNext()) {
                FileItem item = (FileItem) iter.next();
                if (item.isFormField()) {
                    String name = item.getFieldName();
                    String value = item.getString();

                    if (name.equalsIgnoreCase("product_id")) {
                        product_id = value;
                    } else if (name.equalsIgnoreCase("S_ID")) {
                        S_ID = value;
                    } else if (name.equalsIgnoreCase("Seller_oName")) {
                        Seller_oName = value;
                    } else if (name.equalsIgnoreCase("Product_Name")) {
                        Product_Name = value;
                    } else if (name.equalsIgnoreCase("Price")) {
                        Price = value;
                    } else if (name.equalsIgnoreCase("B_Name")) {
                        B_Name = value;
                    } else if (name.equalsIgnoreCase("IFSC")) {
                        IFSC = value;
                    } else if (name.equalsIgnoreCase("AC_NO")) {
                        AC_NO = value;
                    } else if (name.equalsIgnoreCase("A_id")) {
                        A_id = value;
                    } else if (name.equalsIgnoreCase("Pin")) {
                        Pin = value;

                    } else if (name.equalsIgnoreCase("u_id")) {
                        u_id = value;

                    } else if (name.equalsIgnoreCase("User_Name")) {
                        User_Name = value;

                    } else if (name.equalsIgnoreCase("User_address")) {
                        User_address = value;

                    } else if (name.equalsIgnoreCase("User_email")) {
                        User_email = value;

                    } else if (name.equalsIgnoreCase("user_total_amount")) {
                        user_total_amount = value;

                    } else if (name.equalsIgnoreCase("Description")) {
                        Description = value;

                    } else if (name.equalsIgnoreCase("User_Mobile")) {
                        User_Mobile = value;

                    } else if (name.equalsIgnoreCase("seller_ac_no")) {
                        seller_ac_no = value;

                    } else if (name.equalsIgnoreCase("S_address")) {
                        S_address = value;

                    }

                } else {
                }
            }

            Class.forName("com.mysql.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/fake", "root", "admin");

            // Query to check the Pin in the database
            String checkPinQuery = "SELECT PIN_NO FROM add_account WHERE u_id = ?";
            PreparedStatement checkPinStmt = con.prepareStatement(checkPinQuery);
            checkPinStmt.setString(1, u_id);

            ResultSet rs = checkPinStmt.executeQuery();
            if (rs.next()) {
                String dbPin = rs.getString("PIN_NO");

                // Compare the provided Pin with the one in the database
                if (Pin.equals(dbPin)) {

                    String query1 = "INSERT INTO booked_product VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,'YES',?,'Update Soon','Update Soon','Update Soon','NO','update soon',?,?)";
                    PreparedStatement stInsert = con.prepareStatement(query1);
                    stInsert.setInt(1, 0);
                    stInsert.setString(2, product_id);
                    stInsert.setString(3, S_ID);
                    stInsert.setString(4, Seller_oName);
                    stInsert.setString(5, Product_Name);
                    stInsert.setString(6, Price);
                    stInsert.setString(7, B_Name);
                    stInsert.setString(8, IFSC);
                    stInsert.setString(9, AC_NO);
                    stInsert.setString(10, A_id);
                    stInsert.setString(11, Pin);
                    stInsert.setString(12, u_id);
                    stInsert.setString(13, User_Name);
                    stInsert.setString(14, User_address);
                    stInsert.setString(15, User_email);
                    stInsert.setString(16, user_total_amount);
                    stInsert.setString(17, Description);
                    stInsert.setString(18, User_Mobile);
                    stInsert.setString(19, seller_ac_no);
                    stInsert.setString(20, S_address);

                    java.util.Date now = new java.util.Date();
                    java.sql.Date Date = new java.sql.Date(now.getTime());
                    java.sql.Time Time = new java.sql.Time(now.getTime());
                    stInsert.setDate(21, Date);
                    stInsert.setTime(22, Time);

                    int result = stInsert.executeUpdate();

                    if (result > 0) {
                        // Update the Amount in add_account table
                        String query2 = "UPDATE seller_add_account SET Amount = Amount + ? WHERE AC_NO = ?";
                        PreparedStatement stUpdate = con.prepareStatement(query2);
                        stUpdate.setString(1, Price);  // Assuming Total_Price is in string format, convert it to the appropriate type if needed
                        stUpdate.setString(2, seller_ac_no);

                        int updateResult1 = stUpdate.executeUpdate();

                        String updateQuery = "UPDATE add_product SET status1 = 'YES' WHERE product_id = ?";
                        try (PreparedStatement updateSt = con.prepareStatement(updateQuery)) {
                            updateSt.setString(1, product_id);
                            int rowsUpdated = updateSt.executeUpdate();

                            if (rowsUpdated > 0) {
                                System.out.println("Updated sts to YES for " + product_id);
                            }
                        }

                        // Update the Amount in user_add_account table by decreasing Total_Price
                        String query4 = "UPDATE add_account SET Amount = Amount - ? WHERE AC_NO = ?";
                        PreparedStatement stUpdateUser = con.prepareStatement(query4);
                        stUpdateUser.setString(1, Price);  // Assuming Total_Price is in string format
                        stUpdateUser.setString(2, AC_NO);

                        int updateResult2 = stUpdateUser.executeUpdate();

                        if (updateResult1 > 0 && updateResult2 > 0) {
                            session.setAttribute("msg", "Payment Successfully Completed and Accounts Updated!!");
                        } else {
                            session.setAttribute("msg", "Payment Completed, but Account Update Failed.");
                        }

                        response.sendRedirect("user_home.jsp");
                    } else {
                        session.setAttribute("msg", "Payment Declined");
                        response.sendRedirect("buy_product.jsp");
                    }
                } else {
                    session.setAttribute("msg", "Incorrect PIN Number");
                    response.sendRedirect("buy_product.jsp?product_id=" + product_id + "& SELLER_ID=" + S_ID);

                }
            }
        } catch (Exception e) {
            out.println(e);
        } finally {
            out.close();
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            processRequest(request, response);
        } catch (FileUploadException e) {
            Logger.getLogger(buy_product.class.getName()).log(Level.SEVERE, null, e);
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "File upload failed.");
        } catch (ClassNotFoundException e) {
            Logger.getLogger(buy_product.class.getName()).log(Level.SEVERE, null, e);
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Database driver not found.");
        } catch (SQLException e) {
            Logger.getLogger(buy_product.class.getName()).log(Level.SEVERE, null, e);
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Database access error.");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }
}
