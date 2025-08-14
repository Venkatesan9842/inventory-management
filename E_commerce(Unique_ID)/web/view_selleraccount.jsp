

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
       /* Parent container that holds the card */


/* Credit Card Styling */
.credit-card {
    width: 350px;
  height: 222px;
  max-width: 400px;
  padding: 17px;   
     position: relative;
    background: linear-gradient(135deg, #0f6efd, #2a2a72); /* Blue gradient */
    border-radius: 10px;
    box-shadow: 0px 4px 15px rgba(0, 0, 0, 0.1);
    color: white;
    font-family: 'Arial', sans-serif;
    margin-top: 80px;
    margin-bottom: 80px;
     line-height: 1.3;
      display: inline-block;
       margin-left: 60px;
}

.card-type {
    font-size: 18px;
    font-weight: bold;
    text-transform: uppercase;
    margin-bottom: 10px;
}

.card-details {
    margin-top: 15px;
    font-size: 16px;
}

.card-details p {
    margin: 8px 0;
}

.card-details strong {
    color: #ffd700; /* Gold color for labels */
}

.card-actions {
    display: flex;
    justify-content: space-between;
  margin-bottom: 20px;
}

.remove-button,
.default-button {
    padding: 10px 15px;
    border: none;
    border-radius: 5px;
    cursor: pointer;
    font-size: 14px;
    transition: all 0.3s ease;
}

.remove-button {
    background-color: #e63946;
    color: white;
}

.remove-button:hover {
    background-color: #d62828;
}

.default-button {
    background-color: #2a9d8f;
    color: white;
}

.default-button:hover {
    background-color: #1f7f6d;
}

/* Image Styling */
.col-md-6 img {
    max-width: 100%;
    height: auto;
    border-radius: 10px;
}
  .hero .carousel{
            min-height: 80vh;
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
                        <li><a  href="seller_home.jsp">Home</a></li>
                        <li class="dropdown"><a  href="#"><span>Add</span> <i class="bi bi-chevron-down toggle-dropdown"></i></a>
                            <ul>
                              <li><a href="seller_add_account.jsp">Add Account</a></li>
                                
                                <li><a href="add_product.jsp">Add Product</a></li>
                                
                               
                            </ul>
                        </li>
                        <li class="dropdown"><a class="active" href="#"><span>View</span> <i class="bi bi-chevron-down toggle-dropdown"></i></a>
                            <ul>
                                <li><a href="seller_view_product.jsp">View Product</a></li>
                                <li><a href="view_selleraccount.jsp">View Account</a></li>

                                <li><a href="seller_booked_product.jsp">View Booked Product </a></li>

                            </ul>
                        </li>
                        
                         <li><a href="Seller_Dashboard.jsp">Profile</a></li>

                        <li><a href="index.html">Log Out</a></li>

                    </ul>
                    <i class="mobile-nav-toggle d-xl-none bi bi-list"></i>
                </nav>



            </div>
        </header>
              <section id="hero" class="hero section dark-background">
    <div id="hero-carousel" class="carousel slide carousel-fade" data-bs-ride="carousel" data-bs-interval="5000">
        <div class="carousel-item active">
            <img src="assets/img/hero-carousel/seller5.jpg" alt="">
             <div class="carousel-container">
            <h2>Your Account at a Glance</h2>
            <p style="margin-top: 0;  margin-bottom: 1rem;">Here, you can view the account details you have added to receive payments from users.
This includes account information such as the card number, card type and other details.</p>
            <a href="#service" class="btn-get-started">Get Started</a>
          </div>
        </div>
    </div></div>
</section> 
           
        <% String msg = (String) session.getAttribute("msg");
            if (msg != null) {
        %>
        <script> alert("<%=msg%>");</script>
        <% }
        session.removeAttribute("msg");  %>



        <%
            Integer id = (Integer) session.getAttribute("U_Id");
            String Email = (String) session.getAttribute("User");

            if (id != null && Email != null) {
                try {
                    DbConnection db = new DbConnection();
                    ResultSet userResult = db.Select("SELECT * FROM seller_register WHERE S_ID='" + id + "' AND S_email='" + Email + "'");
                    if (userResult.next()) {
                       
                        
        %>
         <selection id="service">
        <h2 class="header-title">Your Accounts Details</h2>

        
        
        
         <%
                        ResultSet rs = db.Select("SELECT * FROM seller_add_account WHERE S_ID='" + id + "'");
                        while (rs.next()) {
                           String BANk_NAME = rs.getString("B_Name");
                            String Card_Number = rs.getString("AC_NO");
                            String Card = rs.getString("IFSC");
                            String accountId = rs.getString("SA_ID");
                            String Amount = rs.getString("Amount");
                    %>

                   
                   <div class="credit-card">
    <p class="card-type">Bank Name: <%= BANk_NAME%></p>
    <div class="card-details">
        <p><strong>Card Number:</strong> <%= Card_Number%></p>
        <p><strong>IFSC Code:</strong> <%= Card%></p>
        <p><strong>Amount:</strong> <%= Amount%></p>
    </div>
                         <div class="card-actions">
                        <form action="Delete_Service_Account1" method="POST" style="display: inline;">
                            <input type="hidden" name="SA_ID" value="<%= accountId%>">
                            <button type="submit" class="remove-button">Remove</button>
                        </form>
                        <form action="Service_Default" method="POST" style="display: inline;">
                            <input type="hidden" name="SA_ID" value="<%= accountId%>">
                            <button type="submit" class="default-button">Default</button>
                        </form>
                    </div>
                                </div>
                    <%
                        }
                    %>
              
    </selection> 

        <%
                    }
                } catch (Exception e) {
                    out.println("Error: " + e.getMessage());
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
 </main>
</footer>

        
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