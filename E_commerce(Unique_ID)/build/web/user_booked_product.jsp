<%-- 
    Document   : View_Booked_Service
    Created on : 12 Nov, 2024, 5:03:29 PM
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
        /* Card Container */
        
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
    flex:2;
    padding-left: 20px;
}

.card1-content p {
    margin: 5px 0;
    font-size: 14px;
    color: #333;
}

.card1-content strong {
    color: #000;
}


 .hero .carousel{
            min-height: 80vh;
        }
        
        
        .service-update {
        display: block ruby;
        justify-content: space-between; /* Aligns the forms side by side */
         margin-top: 15px;
    }
    .cancel {
    background-color: #fd7e14;
    padding: 10px 20px;
    font-size: 16px;
    border: none;
    cursor: pointer;
    border-radius: 5px;
    margin-right: 15px;
    transition: background-color 0.3s ease; /* Smooth transition for background color */
}

.cancel:hover {
    background-color: #f05e23; /* Darker shade on hover */
    transform: scale(1.05); /* Slight scale effect */
}

.complete1 {
  background-color: #9add49;
  padding: 9px 20px;
  font-size: 16px;
  border-radius: 269px;
  border: none;
  margin-left: -2px;
  cursor: pointer;
  transition: background-color 2.5s ease; /* Smooth transition for background color */
}

.complete1:hover {
    background-color: #111110; /* Darker shade on hover */
    transform: scale(1.05); /* Slight scale effect */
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
                    <li><a  href="user_home.jsp">Home</a></li> 
                     <li><a  href="view_product.jsp">View Product</a></li>
                    <li><a href="add_account.jsp">Add Account</a></li>
                    <li><a class="active" href="user_booked_product.jsp">Booked Product</a></li>
                     <li><a href="view_useraccount.jsp">View Account</a></li>
                    <li><a href="index.html">Log Out</a></li>
                    </ul>
                    <i class="mobile-nav-toggle d-xl-none bi bi-list"></i>
                </nav>



            </div>
        </header>

<%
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
      <section id="hero" class="hero section dark-background">
    <div id="hero-carousel" class="carousel slide carousel-fade" data-bs-ride="carousel" data-bs-interval="5000">
        <div class="carousel-item active">
          <img src="assets/img/p5.jpg" alt="">
            <div class="carousel-container">
                 <h2>Explore Product Ratings & Feedback</h2>
                   </div>
        </div>
    </div>
          
</section>
        <h2 class="header-title">Buy Product details</h2>      
        <%
                ResultSet ts = db.Select("SELECT * FROM booked_product WHERE u_id='" + id + "' and status2 = 'YES'");
                while (ts.next()) {
            %>
            
            <div class="card1">
    <!-- Image Section -->
    <div class="card1-image">
        <img src="servlet_2.jsp?product_id=<%= ts.getInt("product_id") %>" alt="Service Image">
        
    </div>
    <!-- Content Section -->
    <div class="card1-content">
            
            <p><strong>Product Name:</strong> <%= ts.getString("Product_Name") %></p>
        <p><strong>Product Owner Name:</strong> <%= ts.getString("Seller_oName") %></p>
        <p><strong>Product Description</strong> <%= ts.getString("Description") %></p>
        <p><strong>Total Price:</strong> <%= ts.getString("Price") %></p>
        <p><strong>Track Status</strong> <%= ts.getString("Service_Status") %></p>
        <div class="service-update">
            
           <div class="complete1">
          
                        <a href="give_review.jsp?book_id=<%= ts.getString("book_id") %> &product_id=<%= ts.getString("product_id") %> &u_id=<%= ts.getString("u_id") %>">GIVE REVIEW</a>
                  
      </div>
            
            </div>
        
    </div>
</div>

           
            <%
                }
            %>
      

<%
        } else {
            out.println("<h3>User not found</h3>");
        }
    } catch (Exception e) {
        out.println("<h3>Error: " + e.getMessage() + "</h3>");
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

</html