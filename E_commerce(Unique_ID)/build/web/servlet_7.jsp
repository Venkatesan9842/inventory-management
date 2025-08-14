<%@ page import="java.sql.*,java.io.*" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE HTML>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Image Servlet</title>
</head>
<body>
<%
    int uid = Integer.parseInt(request.getParameter("product_id"));
    String connectionURL = "jdbc:mysql://localhost:3306/fake";
    ResultSet rs = null;
    PreparedStatement psmnt = null;
    InputStream sImage = null;
    Connection con = null;

    try {
        Class.forName("com.mysql.jdbc.Driver").newInstance();
        con = DriverManager.getConnection(connectionURL, "root", "admin");

        psmnt = con.prepareStatement("SELECT qr_code_image FROM add_product WHERE product_id = ?");
        psmnt.setInt(1, uid);
        rs = psmnt.executeQuery();

        if (rs.next()) {
            sImage = rs.getBinaryStream("qr_code_image");
            response.setContentType("image/png");

            // Using the existing OutputStream
            OutputStream out1 = response.getOutputStream();
            byte[] buffer = new byte[4096];
            int bytesRead;

            while ((bytesRead = sImage.read(buffer)) != -1) {
                out1.write(buffer, 0, bytesRead);
            }

            out1.flush(); // Ensure all data is sent
        } else {
            out.println("No image found for the given ID.");
        }

    } catch (Exception ex) {
        out.println("Error: " + ex.getMessage());
        ex.printStackTrace();
    } finally {
        // Close the resources
        if (rs != null) try { rs.close(); } catch (SQLException e) { /* Ignore */ }
        if (psmnt != null) try { psmnt.close(); } catch (SQLException e) { /* Ignore */ }
        if (con != null) try { con.close(); } catch (SQLException e) { /* Ignore */ }
    }
%>
</body>
</html>
