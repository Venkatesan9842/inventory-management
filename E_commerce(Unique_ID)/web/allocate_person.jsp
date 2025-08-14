<%-- 
    Document   : ServComp_Approve
    Created on : 16 Nov, 2024, 6:13:39 PM
    Author     : trios
--%>

<%@page import="Connection.DbConnection"%>
<%@ page import="java.sql.PreparedStatement" %>
<%@ page import="java.sql.SQLException" %>
<%@ page import="java.sql.DriverManager" %>
<%@ page import="java.sql.Connection" %>
<%@ page import="java.sql.ResultSet" %>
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


.complete {
  background-color: #dd9fd1;
  padding: 9px 20px;
  font-size: 16px;
  border-radius: 19px;
    border-top-left-radius: 19px;
    border-top-right-radius: 19px;
    border-bottom-right-radius: 19px;
    border-bottom-left-radius: 19px;
  border: none;
  margin-left: 3px;
   cursor: pointer;
    transition: background-color 2.5s ease; /* Smooth transition for background color */
}

a {
  color: #171716;
  text-decoration: none;
  transition: 0.3s;
}
.complete:hover {
    background-color: #d08abb; /* Darker shade on hover */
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

  <style>
   
    table {
      margin: 20px auto;
      border-collapse: collapse;
      width: 50%;
      background: #fff;
      box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
    }
    table td, table th {
      padding: 10px;
      text-align: left;
    }
    h4 {
      text-align: center;
      color: #333;
      margin-top: 20px;
    }
    input[type="submit"] {
      background: #4CAF50;
      color: #fff;
      border: none;
      padding: 10px 20px;
      cursor: pointer;
      border-radius: 5px;
    }
    input[type="submit"]:hover {
      background: #45a049;
    }
  </style>

  <%
      DbConnection db = new DbConnection();
      StringBuilder userNameMap = new StringBuilder("{");

      try {
          ResultSet ts = db.Select("SELECT D_email, D_Name, address FROM delivery_reg");

          while (ts.next()) {
              String email = ts.getString("D_email");
              String name = ts.getString("D_Name");
              String address = ts.getString("address");

              userNameMap.append("\"").append(email).append("\": { \"name\": \"").append(name).append("\", \"address\": \"").append(address).append("\" },");
          }

          if (userNameMap.length() > 1) {
              userNameMap.setLength(userNameMap.length() - 1); // Remove trailing comma
          }
      } catch (SQLException e) {
          out.println("<script>alert('Database error: " + e.getMessage() + "');</script>");
      } finally {
          userNameMap.append("}");
      }
  %>

  <script type="text/javascript">
    const userNameMap = <%= userNameMap.toString() %>;

    function updateUserName() {
        const select = document.getElementById("uname");
        const selectedEmail = select.value;
        const userNameField = document.getElementById("userName");
        const addressField = document.getElementById("address");

        if (userNameMap[selectedEmail]) {
            userNameField.value = userNameMap[selectedEmail].name;
            addressField.value = userNameMap[selectedEmail].address;
        } else {
            userNameField.value = "";
            addressField.value = "";
        }
    }

    function validateForm() {
        const select = document.getElementById("uname");
        if (select.value === "Select Owner Name") {
            alert("Please select a delivery person.");
            return false;
        }
        return true;
    }
  </script>

</head>
  <body class="index-page">
        
   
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
                    
                     <li class="dropdown"><a href="#"><span>Approval</span> <i class="bi bi-chevron-down toggle-dropdown"></i></a>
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
                <li><a  class="active" href="Allocate_deliveryperson.jsp"> Allocate Product</a></li>
                <li><a href="index.html">Log Out</a></li>

                    </ul>
                    <i class="mobile-nav-toggle d-xl-none bi bi-list"></i>
                </nav>


            </div>
        </header>
        <% 
            String msg = (String) session.getAttribute("msg");
            if (msg != null) {
            %>
            <script> alert("<%=msg%>");</script>
            <% 
            }
            session.removeAttribute("msg");  
            %>


      
            <section id="hero" class="hero section dark-background">
    <div id="hero-carousel" class="carousel slide carousel-fade" data-bs-ride="carousel" data-bs-interval="5000">
        <div class="carousel-item active">
            <img src="assets/img/hero-carousel/booking.jpg" alt="">
            <div class="carousel-container">
                 <h2></h2>
                   </div>
        </div>
    </div>
</section>
        <h2 class="header-title">Allocate Product </h2>

  <form action="allocate_person" method="post" onsubmit="return validateForm()">
      <center>
         
          <table>
              <tr>
                  <td><label for="D_email">DELIVERY PERSON EMAIL</label></td>
                  <td>:</td>
                  <td>
                      <select id="uname" name="delivery_email" onchange="updateUserName()" required>
                          <option value="Select Owner Name">SELECT DELIVERY PERSON</option>
                          <%
                              ResultSet ts = db.Select("SELECT D_email FROM delivery_reg");
                              while (ts.next()) {
                          %>
                          <option value="<%= ts.getString("D_email") %>"><%= ts.getString("D_email") %></option>
                          <%
                              }
                          %>
                      </select>
                  </td>
              </tr>
              <tr>
                  <td><label for="userName">DELIVERY PERSON NAME</label></td>
                  <td>:</td>
                  <td>
                      <input type="text" id="userName" name="delivery_name" readonly>
                  </td>
              </tr>
              <tr>
                  <td><label for="address">DELIVERY ADDRESS</label></td>
                  <td>:</td>
                  <td>
                      <input type="text" id="address" name="D_address" readonly>
                  </td>
                  
              </tr>
              <%
                  String book_id = request.getParameter("book_id");
                  String query = "SELECT * FROM booked_product WHERE book_id='" + book_id + "'";
                  ResultSet ts1 = db.Select(query);
                  if (ts1.next()) {
              %>
              <tr>
                  <td><input type="hidden" name="book_id" value="<%= ts1.getString("book_id") %>" required></td>
              </tr>
              <%
                  }
              %>
              <tr>
              <td colspan="3" align="center">
                    <center>   <input type="submit" value="SEND"></center>
                  </td>
              </tr>
          </table>
      </center>
  </form>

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
