<%-- 
    Document   : ServComp_Approve
    Created on : 16 Nov, 2024, 6:13:39 PM
    Author     : trios
--%>

<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="Connection.DbConnection"%>
<!DOCTYPE html>
<html lang="en">

    <head>
        <meta charset="utf-8">
        <meta content="width=device-width, initial-scale=1.0" name="viewport">
        <title>Product Booking</title>
        <meta name="description" content="">
        <meta name="keywords" content="">
        <!-- Fonts -->
        <link href="https://fonts.googleapis.com" rel="preconnect">
        <link href="https://fonts.gstatic.com" rel="preconnect" crossorigin>
        <link href="https://fonts.googleapis.com/css2?family=Roboto:ital,wght@0,100;0,300;0,400;0,500;0,700;0,900;1,100;1,300;1,400;1,500;1,700;1,900&family=Poppins:ital,wght@0,100;0,200;0,300;0,400;0,500;0,600;0,700;0,800;0,900;1,100;1,200;1,300;1,400;1,500;1,600;1,700;1,800;1,900&family=Raleway:ital,wght@0,100;0,200;0,300;0,400;0,500;0,600;0,700;0,800;0,900;1,100;1,200;1,300;1,400;1,500;1,600;1,700;1,800;1,900&display=swap" rel="stylesheet">

        <!-- Vendor CSS Files -->
        <link href="assets/vendor/bootstrap/css/bootstrap.min.css" rel="stylesheet">
        <link href="assets/vendor/bootstrap-icons/bootstrap-icons.css" rel="stylesheet">
        <link href="assets/vendor/aos/aos.css" rel="stylesheet">
        <link href="assets/vendor/glightbox/css/glightbox.min.css" rel="stylesheet">
        <link href="assets/vendor/swiper/swiper-bundle.min.css" rel="stylesheet">

        <!-- Main CSS File -->
        <link href="assets/css/main.css" rel="stylesheet">

    </head>
   <style>
       /* Card Container */
        /* Header Styling */
.header-title {
    text-align: center;
    font-size: 2rem;
    font-weight: bold;
    color: #740058;

    text-transform: uppercase;
    background-color: #dd9fd1;
    padding: 10px;
  
    box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
}

   .card1 {
    display: flex;
    align-items: center;
    border: 1px solid #ddd;
    border-radius: 10px;
    overflow: hidden;
    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
    transition: transform 0.3s ease, box-shadow 0.3s ease;
    margin-bottom: 30px;
    background-color: #fff;
    width: 100%;
    padding: 20px;

}

.card1:hover {
    transform: translateY(-5px);
    box-shadow: 0 6px 12px rgba(0, 0, 0, 0.2);
}

/* Service Image Styling */
.card1-image img {
    width: 300px;
    height: 220px;
    object-fit: cover;
    border-radius: 8px;
    margin-right: 20px;
}     
        
        
        
        
/* Image Section */
.card1-image {
    flex: 1;
    text-align: center;
}

/* Content Section */
.card1-content {
    flex: 2;
    padding-left: 20px;
}

.card1-content p {
    margin: 5px 0;
    font-size: 14px;
    color: #333;
    font-size: 18px;
    line-height: 2rem;
}

.card1-content strong {
    color: #000;
}

/* General Button Style */
.btn {
    padding: 10px 20px;
    font-size: 16px;
    font-weight: bold;
    text-decoration: none;
    border-radius: 5px;
    display: inline-block;
    text-align: center;
    margin: 5px;
    transition: background-color 0.3s, color 0.3s;
}

/* Approved Button Style */
.approved-btn {
    background-color: #28a745;  /* Green */
    color: white;
    border: 1px solid #28a745;
}

.approved-btn:hover {
    background-color: #218838;  /* Darker green on hover */
    color: white;
}

/* Rejected Button Style */
.rejected-btn {
    background-color: #dc3545;  /* Red */
    color: white;
    border: 1px solid #dc3545;
}

.rejected-btn:hover {
    background-color: #c82333;  /* Darker red on hover */
    color: white;
}

/* Optional: Space between buttons */
.card-actions span {
    font-size: 18px;
    margin: 0 10px;
    color: #6c757d;
}





        </style>
     <body class="index-page">
        

        <header id="header" class="header d-flex align-items-center fixed-top">
            <div class="container-fluid container-xl position-relative d-flex align-items-center">

                <a href="index.html" class="logo d-flex align-items-center me-auto">
                    <!-- Uncomment the line below if you also wish to use an image logo -->
                    <!-- <img src="assets/img/logo.png" alt=""> -->
                  <h1 class="sitename"><span>Quick</span> Cart</h1>
                </a>

               
        <nav id="navmenu" class="navmenu">
                    <ul>
                    <li><a  href="admin_home.jsp">Home</a></li>
                    
                     <li class="dropdown"><a class="active" href="#"><span>Approval</span> <i class="bi bi-chevron-down toggle-dropdown"></i></a>
            <ul>
              <li><a href="user_request.jsp">User</a></li>
              
              <li><a href="seller_request.jsp">Seller</a></li>
               
               <li><a href="delivery_approval.jsp">Delivery</a></li>
              
            </ul>
          </li>  
          <li class="dropdown"><a href="#"><span>View</span> <i class="bi bi-chevron-down toggle-dropdown"></i></a>
            <ul>
            
              <li><a href="all_view_seller_details.jsp">View Seller Details</a></li>
               <li><a href="all_view_customer_details.jsp">View Customer Details</a></li>
              
            </ul>
          </li>    
                <li><a  href="Allocate_deliveryperson.jsp"> Allocate Product</a></li>
                <li><a href="index.html">Log Out</a></li>

                    </ul>
                    <i class="mobile-nav-toggle d-xl-none bi bi-list"></i>
                </nav>




            </div>
        </header>
         
            <section id="hero" class="hero section dark-background">
    <div id="hero-carousel" class="carousel slide carousel-fade" data-bs-ride="carousel" data-bs-interval="5000">
        <div class="carousel-item active">
            <img src="assets/img/hero-carousel/booking.jpg" alt="">
            <div class="carousel-container">
                 <h2>Account Pending Approval</h2>
                   </div>
        </div>
    </div>
</section>
         
         
        
         <% String msg=(String)session.getAttribute("msg");
    if(msg!=null){
    %>
    <script> alert("<%=msg %>"); </script>
    <% } session.removeAttribute("msg");  %>
    
    
    
   <h2 class="header-title">User Approval List</h2>
      
       <div class="container1">
     
    <div class="row justify-content-center">
          
        
                <%  
                    DbConnection db1 = new DbConnection();
                    String query = "SELECT * FROM user_register WHERE sts='NO'";
                    ResultSet rs = db1.Select(query);
                    while (rs.next()) {
                %>
                
                
                
                
                  <div class="card1">
            <div class="card1-image">
                <img src="servlet_1.jsp?u_id=<%= rs.getInt("u_id") %>" class="card-img" alt="Profile Picture" width="200px" height="250px">
            </div>
            
            <div class="card1-content">                
                <p class="card-text">
                    <strong>User Name:</strong> <%= rs.getString("Name") %><br>
                    <strong>Email ID:</strong> <%= rs.getString("email") %><br>
                    <strong>Mobile No:</strong> <%= rs.getString("phone") %><br>
                    <strong>Address:</strong><%= rs.getString("address") %><br>                                       
                </p>
                
         
                 <div class="card-actions">
    <a href="request1.jsp?u_id=<%= rs.getString("u_id") %>" class="btn approved-btn">Approve</a> 
   
    <a href="request2.jsp?u_id=<%= rs.getString("u_id") %>" class="btn rejected-btn">Reject</a>
</div>
   </div>
              </div>
</div>
     </div>
                
                <script>
function confirmBlock() {
    return confirm("Are you sure you want to Block the User?");
}
</script>
       <br>
        <%
            }
        %>

    
                
          <footer id="footer" class="footer dark-background">

  <div class="container footer-top">
    <div class="row gy-4">
      <div class="col-lg-4 col-md-6 footer-about">
        <a href="index.html" class="d-flex align-items-center">
          <span class="sitename">Quick Cart</span>
        </a>
        <div class="footer-contact pt-3">
          <p>Quick Cart ,</p>
          <p>Cyber Tech Park, Bangalore, 560103.</p>
          <p class="mt-3"><strong>Phone:</strong> <span>+91 99876 54321</span></p>
          <p><strong>Email:</strong> <span>support@quickcart.com</span></p>
        </div>
      </div>

      <div class="col-lg-2 col-md-3 footer-links">
        <h4>Useful Links</h4>
        <ul>
          <li><i class="bi bi-chevron-right"></i> <a href="#">Home</a></li>
          <li><i class="bi bi-chevron-right"></i> <a href="#about">About Us</a></li>
          <li><i class="bi bi-chevron-right"></i> <a href="#services">Services</a></li>
          <li><i class="bi bi-chevron-right"></i> <a href="User_Reg.jsp">Register</a></li>
        </ul>
      </div>

      <div class="col-lg-2 col-md-3 footer-links">
        <h4>Verification Services</h4>
        <ul>
          <li><i class="bi bi-chevron-right"></i> <a href="#">Medical Products</a></li>
          <li><i class="bi bi-chevron-right"></i> <a href="#">Electronic Gadgets</a></li>
          <li><i class="bi bi-chevron-right"></i> <a href="#">Luxury Goods</a></li>
          <li><i class="bi bi-chevron-right"></i> <a href="#">Consumer Products</a></li>
        </ul>
      </div>

      <div class="col-lg-4 col-md-12">
        <h4>Follow Us</h4>
        <p>Stay connected on social media for updates</p>
        <div class="social-links d-flex">
          <a href=""><i class="bi bi-twitter-x"></i></a>
          <a href=""><i class="bi bi-facebook"></i></a>
          <a href=""><i class="bi bi-instagram"></i></a>
          <a href=""><i class="bi bi-linkedin"></i></a>
        </div>
      </div>

    </div>
  </div>

</footer>


  <!-- Scroll Top -->
  <a href="#" id="scroll-top" class="scroll-top d-flex align-items-center justify-content-center"><i class="bi bi-arrow-up-short"></i></a>

  <!-- Preloader -->
  <div id="preloader"></div>

  <!-- Vendor JS Files -->
  <script src="assets/vendor/bootstrap/js/bootstrap.bundle.min.js"></script>
  <script src="assets/vendor/php-email-form/validate.js"></script>
  <script src="assets/vendor/aos/aos.js"></script>
  <script src="assets/vendor/glightbox/js/glightbox.min.js"></script>
  <script src="assets/vendor/imagesloaded/imagesloaded.pkgd.min.js"></script>
  <script src="assets/vendor/isotope-layout/isotope.pkgd.min.js"></script>
  <script src="assets/vendor/swiper/swiper-bundle.min.js"></script>

  <!-- Main JS File -->
  <script src="assets/js/main.js"></script>

</body>

</html>
