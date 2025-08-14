<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="Connection.DbConnection"%>
<!DOCTYPE html>
<html lang="en">

   <head>
        <meta charset="utf-8">
        <meta content="width=device-width, initial-scale=1.0" name="viewport">
        <title>Service Booking</title>
        <meta name="description" content="">
        <meta name="keywords" content="">

        <!-- Favicons -->
         
        <link href="assets/img/apple-touch-icon.png" rel="apple-touch-icon">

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
       
        .review-section {
            background: #f4f6f7;
            padding: 40px;
            border-radius: 10px;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
            margin-top: 40px;
        }
.review-card {
  background: linear-gradient(145deg, #ff512f, #dd2476);
  padding: 15px;  /* Reduced padding */
  border-radius: 6px; /* Slightly smaller border radius */
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1); /* Lighter shadow */
  margin-bottom: 20px; /* Reduced margin */
  max-width: 600px; /* Set a maximum width */
  margin: 10px auto; /* Center the card */
}

.review-card p {
  font-size: 1em; /* Slightly smaller font */
  color: #f8f9fa; /* Light text for contrast */
}
  
       .review-card p {
  font-size: 1.1em;
  color: #f8f9fa; /* Light gray for better contrast */
}

     
        .review-card p {
  font-size: 1.1em;
  color: #090508;
}

        .review-card .score {
            font-size: 1.2em;
            font-weight: bold;
            color: #f39c12;
        }

      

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

    </style>
</head>
  <body class="index-page">
  <%
      String product_id = request.getParameter("product_id");
            String book_id = request.getParameter("book_id");
            String u_id = request.getParameter("u_id");

      
    Integer id = (Integer) session.getAttribute("U_Id");
    String Email = (String) session.getAttribute("User");

    if (id == null || Email == null) {
        session.setAttribute("msg", "Session Out Please Login");
        response.sendRedirect("error.jsp");
        return;
    }

    try {
        DbConnection db = new DbConnection();
        ResultSet userResult = db.Select("SELECT * FROM user_register WHERE u_id='" + id + "' AND email='" + Email + "'");
        
        if (userResult.next()) {
%>

 <header id="header" class="header d-flex align-items-center fixed-top">
            <div class="container-fluid container-xl position-relative d-flex align-items-center">

                <a href="index.html" class="logo d-flex align-items-center me-auto">
                    <!-- Uncomment the line below if you also wish to use an image logo -->
                    <!-- <img src="assets/img/logo.png" alt=""> -->
                    <h1 class="sitename"><span>Quick</span> Cart</h1>

                </a>

                <nav id="navmenu" class="navmenu">
                    <ul>
                    <li><a  href="user_home.jsp">Home</a></li> 
                     <li><a class="active" href="view_product.jsp">View Product</a></li>
                    <li><a href="add_account.jsp">Add Account</a></li>
                    <li><a href="user_booked_product.jsp">Booked Product</a></li>
                     <li><a href="view_useraccount.jsp">View Account</a></li>
                    <li><a href="index.html">Log Out</a></li>

                    </ul>
                    <i class="mobile-nav-toggle d-xl-none bi bi-list"></i>
                </nav>

            </div>
        </header>
      <section id="hero" class="hero section dark-background">
    <div id="hero-carousel" class="carousel slide carousel-fade" data-bs-ride="carousel" data-bs-interval="5000">
        <div class="carousel-item active">
           <img src="assets/img/p5.jpg" alt="">
           
            <div class="carousel-container">
                 <h2>What Our Customers Are Saying</h2>

                   </div>
        </div>
    </div></div>
</section> 
         
      <% 
        String msg = (String) session.getAttribute("msg");
        if (msg != null) {
        %>
        <script> alert("<%=msg%>");</script>
        <% 
        }
        session.removeAttribute("msg");  
        %>
    
                
      
           <h2 class="header-title">View Customer Reviews</h2>
          <div class="container review-section">
        <div class="container">
            
          
       
            <%
                ResultSet ts = db.Select("SELECT Product_Id, User_Name, Total, messages, Time FROM review WHERE product_id='" + product_id + "' ORDER BY Time DESC");
                
                while (ts.next()) {
                    String Product_Id = ts.getString("Product_Id");           
                    String User_Name = ts.getString("User_Name");
                    String Review = ts.getString("messages");
                    String Rating = ts.getString("Total");
                    String Review_Date = ts.getString("Time");
            %>
            <div class="review-card">
                <h4><i class="fas fa-user"></i> <%= User_Name %></h4>                
                
                <p><strong>Review:</strong> <%= Review %></p>
               <p class="score">Score: <%= Rating %></p>
                <p><strong>Review Date:</strong> <%= Review_Date %></p>
            </div>
            <%
                }
            %>
        </div>
        <%
                } else {
                    out.println("<p class='text-danger text-center'>Invalid User Session.</p>");
                }
            } catch (Exception e) {
                out.println("<p class='text-danger text-center'>Error: " + e.getMessage() + "</p>");
            }
        %>
    </div>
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