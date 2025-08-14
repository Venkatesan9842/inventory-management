import QRCODE.QRcodegenerate;
import java.io.IOException;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import org.apache.commons.fileupload.FileItem;
import org.apache.commons.fileupload.disk.DiskFileItemFactory;
import org.apache.commons.fileupload.servlet.ServletFileUpload;

@WebServlet("/add_product")
@MultipartConfig
public class add_product extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // JDBC connection parameters
    private static final String DB_URL = "jdbc:mysql://localhost:3306/fake";
    private static final String DB_USER = "root";
    private static final String DB_PASS = "admin";

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String Product_Name = "";
        String Price = "";
        String Description = "";
        
        String Name = "";
        String email = "";
        String S_ID = "";
        String S_address = "";

        InputStream image1InputStream = null;

        if (ServletFileUpload.isMultipartContent(request)) {
            try {
                Class.forName("com.mysql.jdbc.Driver");

                List<FileItem> multiparts = new ServletFileUpload(new DiskFileItemFactory()).parseRequest(request);

                for (FileItem item : multiparts) {
                    if (item.isFormField()) {
                        switch (item.getFieldName()) {
                            case "Product_Name":
                                Product_Name = item.getString();
                                break;
                            case "Price":
                                Price = item.getString();
                                break;
                            case "Description":
                                Description = item.getString();
                                break;
                           
                            case "Name":
                                Name = item.getString();
                                break;
                            case "email":
                                email = item.getString();
                                break;
                            case "S_ID":
                                S_ID = item.getString();
                                break;
                                 case "S_address":
                                S_address = item.getString();
                                break;
                        }
                    } else {
                        if ("Image1".equals(item.getFieldName())) {
                            image1InputStream = item.getInputStream();
                        }
                    }
                }

                // Generate QR Code
                String qrCodeContent = String.format("Product Name: %s, Price: %s, Description: %s, Seller_Name: %s",
                        Product_Name, Price, Description, Name);
                byte[] qrCodeImage = QRcodegenerate.generateQRCodeImage(qrCodeContent, 200, 200);

                // Insert data into the database
                try (Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS)) {
                    String sql = "INSERT INTO add_product (Product_Name, Price, Description, Name, email, S_ID, Image1, qr_code_image,sts,status1,S_address) "
                               + "VALUES (?, ?, ?, ?, ?, ?, ?, ?,'Approved','NO',?)";

                    try (PreparedStatement statement = conn.prepareStatement(sql)) {
                        statement.setString(1, Product_Name);
                        statement.setString(2, Price);
                        statement.setString(3, Description);
                        statement.setString(4, Name);
                        statement.setString(5, email);
                        statement.setString(6, S_ID);
                        statement.setString(9, S_address);

                        if (image1InputStream != null) {
                            statement.setBlob(7, image1InputStream);
                        } else {
                            statement.setNull(7, java.sql.Types.BLOB);
                        }

                        statement.setBytes(8, qrCodeImage);

                        int row = statement.executeUpdate();
                        if (row > 0) {
                            request.setAttribute("message", "Uploaded successfully");
                        } else {
                            request.setAttribute("message", "Failed to upload data and files");
                        }
                    }
                }
            } catch (Exception ex) {
                request.setAttribute("message", "File upload failed due to: " + ex.getMessage());
                ex.printStackTrace();
            }
        } else {
            request.setAttribute("message", "Sorry, this Servlet only handles file upload requests");
        }

        request.getRequestDispatcher("/add_product.jsp").forward(request, response);
    }
}
