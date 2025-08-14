<%@ page import="java.sql.*" %>
<%@ page import="Connection.DbConnection" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    // Retrieve form parameters
    String book_id = request.getParameter("book_id");
    String product_id = request.getParameter("product_id");
    String u_id = request.getParameter("u_id");
    String Product_Name = request.getParameter("Product_Name");
    String Seller_oName = request.getParameter("Seller_oName");
    String User_Name = request.getParameter("User_Name");
    String rating = request.getParameter("rating");
    String review = request.getParameter("review");

    // Get current date and time
    java.text.SimpleDateFormat sdf = new java.text.SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
    String reviewDate = sdf.format(new java.util.Date());

    // Database connection
    Connection con = null;
    PreparedStatement ps = null;

    try {
        DbConnection db = new DbConnection();
        con = db.getConnection();  // Ensure you have a method to get the connection

        // Insert review into database
        String query = "INSERT INTO reviews (book_id, product_id, u_id, User_Name, Product_Name, Seller_oName, Rating, Review, Review_Date) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
        ps = con.prepareStatement(query);
        ps.setString(1, book_id);
        ps.setString(2, product_id);
        ps.setString(3, u_id);
        ps.setString(4, User_Name);
        ps.setString(5, Product_Name);
        ps.setString(6, Seller_oName);
        ps.setString(7, rating);
        ps.setString(8, review);
        ps.setString(9, reviewDate);

        int result = ps.executeUpdate();

        if (result > 0) {
            session.setAttribute("msg", "Review submitted successfully!");
            response.sendRedirect("user_home.jsp"); // Redirect to a success page
        } else {
            session.setAttribute("msg", "Failed to submit review.");
            response.sendRedirect("error.jsp"); // Redirect to an error page
        }
    } catch (Exception e) {
        e.printStackTrace();
        session.setAttribute("msg", "Error: " + e.getMessage());
        response.sendRedirect("error.jsp");
    } finally {
        try {
            if (ps != null) ps.close();
            if (con != null) con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
%>
