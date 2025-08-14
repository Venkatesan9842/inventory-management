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
        <link href="assets/css/inadmin.css" rel="stylesheet">

    </head>
   
        <style>
            .container{
                
            
            max-width: 100%;
  }
  .hero .carousel{
            min-height: 80vh;
        }
         button {
             background-color: #FB583D;
      padding: 5px 20px;            /* Add padding */
      font-size: 16px;               /* Set font size */
      cursor: pointer;              /* Change cursor to pointer on hover */
      border: none;                 /* Remove border */
      border-radius: 5px;           /* Rounded corners */
      margin-right: 20px;   
      margin-top: 10px;  
      margin-bottom: 10px;  /* Add space between buttons */
      transition: background-color 0.3s, transform 0.3s; /* Add smooth transition */
    }

    /* Online button style */
    button[value="Completed"] {
      background-color: #4CAF50; /* Green background */
      color: white;              /* White text */
    }

    /* Offline button style */
    button[value="Pending"] {
      background-color: #f44336; /* Red background */
      color: white;              /* White text */
    }

    /* Button hover effect */
    button:hover {
      transform: scale(1.1);      /* Slightly enlarge button on hover */
    }

    /* Button active state */
    button:active {
      transform: scale(1);        /* Button goes back to normal size when clicked */
      background-color: #3e8e41;  /* Slightly darker green when clicked */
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
                    <li><a  href="delivery_home.jsp">Home</a></li> 
                    
                   <li><a class="active" href="view_allocateproduct.jsp">View Allocated Product</a></li> 
                    <li><a href="index.html">Log Out</a></li>

                    </ul>
                    <i class="mobile-nav-toggle d-xl-none bi bi-list"></i>
                </nav>

            </div>
        </header>
            </div>
        </header>

       
         <%
    Integer id = (Integer) session.getAttribute("U_Id");
    String name = (String) session.getAttribute("User");

    if (id != null && name != null) {
        try {
            DbConnection db = new DbConnection();
            ResultSet rs = db.Select("SELECT * FROM delivery_reg WHERE D_email='" + name + "'");
            if (rs.next()) {
                String userName = rs.getString("address");
%>

            
    <main class="main">

            <section id="hero" class="hero section dark-background">
    <div id="hero-carousel" class="carousel slide carousel-fade" data-bs-ride="carousel" data-bs-interval="5000">
        <div class="carousel-item active">
            <img src="assets/img/hero-carousel/38.jpg" alt="">
            <div class="carousel-container">
                <h2>View Product</h2>
               
            </div>
        </div>
    </div>
</section>


   <selection id="service">
       
 
            <h2 class="header-title">View Product details</h2>
        <div class="container">

            <div class="row justify-content-center">
         <%
                ResultSet ts = db.Select("SELECT * FROM booked_product WHERE delivery_email='" + name + "'");
            %>      
                <%
                while (ts.next()) {
                    String book_id = ts.getString("book_id");
                    String product_id = ts.getString("product_id");
                    String S_ID = ts.getString("S_ID");
                    String u_id = ts.getString("u_id");
                     String Service_Status = ts.getString("Service_Status");
                    String Price = ts.getString("Price");
                     String User_Name = ts.getString("User_Name");
                      String User_email = ts.getString("User_email");
                       String Seller_oName = ts.getString("Seller_oName");
                        String User_address = ts.getString("User_address");
                         String Product_Name = ts.getString("Product_Name");
                         String User_Mobile = ts.getString("User_Mobile");
// Assuming you have a status field in the database
                %>
              <div class="card1">
                     <div class="card1-image">
                    <img src="servlet_2.jsp?product_id=<%= product_id %>" alt="Service Man Image" style="width: 300px; height: 250px;">
                     </div>
                     <div class="card1-content">                
                         <p class="card-text">
                             <strong>Seller Name:</strong>  <%= ts.getString("Seller_oName") %><br>
                              <strong>Seller Address</strong>  <%= ts.getString("S_address") %><br>
                             <strong>User Name:</strong>  <%= ts.getString("User_Name") %><br>
                              <strong>Product Name:</strong>  <%= ts.getString("Product_Name") %><br>
                               <strong>Product Price</strong>  <%= ts.getString("Price") %><br>
                              <strong>User Number</strong> <%= ts.getString("User_Mobile") %><br>
                                <strong>User Mail</strong> <%= ts.getString("User_email") %><br>
                             <strong>Address:</strong> <%= ts.getString("User_address") %><br>
                             <strong>Update:</strong> <%= ts.getString("Service_Status") %><br>
                         </p>
                     <div class="card-actions">
                    <!-- Actions: Buttons to change status -->
                        <form action="update_sts" method="post">
    <input type="hidden" name="book_id" value="<%= book_id %>">
    
    <input type="hidden" name="User_Mobile" value="<%= User_Mobile %>">
    <input type="hidden" name="User_email" value="<%= User_email %>">
   <input type="hidden" name="User_Name" value="<%= User_Name %>">
    <input type="hidden" name="User_address" value="<%= User_address %>">
    <input type="hidden" name="Seller_oName" value="<%= Seller_oName %>">
    <input type="hidden" name="Product_Name" value="<%= Product_Name %>">
    
     <button type="submit" name="Service_Status" value="Completed">Completed</button>
                        <button type="submit" name="Service_Status" value="Pending">Pending</button>
</form>         
                </div>
                          </div>
                          </div>
            </div>
                               </div>
                        
                <%
                }
                %>
         </selection>

            <% 
                }
            } catch (Exception e) {
                out.println("<div class='error-message'>Error: " + e.getMessage() + "</div>");
            }
            } else {
                session.setAttribute("msg", "Session Out Please Login");
                response.sendRedirect("error.jsp");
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