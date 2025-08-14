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
<script src="https://cdn.jsdelivr.net/npm/web3/dist/web3.min.js"></script>
    </head>
    <style>
        
        /* Hero Section */




h2 {
    font-size: 36px;
    margin-bottom: 20px;
    font-weight: bold;
}

form.user-home {
    display: flex;
    justify-content: center;
    align-items: center;
    gap: 15px;
}

.form-input {
    padding: 12px;
    width: 250px;
    border: 1px solid #ddd;
    border-radius: 5px;
    font-size: 16px;
    color: #333;
    outline: none;
    transition: all 0.3s ease;
}

.form-input:focus {
    border-color: #ff6347;
    box-shadow: 0 0 5px rgba(255, 99, 71, 0.5);
}

.btn-get-started {
    padding: 12px 30px;
    background-color: #ff6347; /* Tomato color */
    color: white;
    border: none;
    border-radius: 5px;
    cursor: pointer;
    font-size: 18px;
    transition: background-color 0.3s ease;
}

.btn-get-started:hover {
    background-color: #e55347; /* Darker shade of Tomato */
}

@media screen and (max-width: 768px) {
    .form-input {
        width: 200px;
    }

    .btn-get-started {
        padding: 12px 25px;
    }
}

.service-card {
    background-color: white;
    padding: 20px 100px;
    margin-bottom: 20px;
    border-radius: 8px;
    box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
    display: flex;
    flex-direction: row; /* Change to row to align image and details side by side */
    align-items: center; /* Center align content vertically */
}

.service-image {
    flex-shrink: 0; /* Prevent the image from shrinking */
    margin-right: 20px; /* Space between image and details */
}

.service-image img {
    width: 350px; /* Set image width */
    height: auto; /* Set image height */
    border-radius: 8px;
}

.service-details {
    display: flex;
    flex-direction: column; 
    padding-left: 60px;
}

.service-details h3 {
    font-size: 18px;
    color: #34495e;
    margin-bottom: 10px;
}

.book-button {
    padding: 10px 15px;
    background-color: #27ae60;
    color: white;
    border: none;
    border-radius: 5px;
    cursor: pointer;
    margin-top: 10px;
}

.book-button:hover {
    background-color: #2ecc71;
}

.footer-contact pt-3 p {
    font-size: 18px;
    color: #fff;
}

h2 {
    font-size: 22px;
    margin-bottom: 10px;
}

.container {
    max-width: 1200px;
    margin: 0 auto;
    padding: 20px;
}


    </style>
<script>
            async function connectMetaMask() {
                if (typeof window.ethereum !== 'undefined') {
                    try {
                        // Request account access
                        const accounts = await window.ethereum.request({ method: 'eth_requestAccounts' });
                        console.log("Connected account:", accounts[0]);

                        // Display connected account
                        document.getElementById("metaMaskStatus").innerHTML = "Connected: " + accounts[0];
                    } catch (error) {
                        console.error("Error connecting to MetaMask:", error);
                        document.getElementById("metaMaskStatus").innerHTML = "Connection failed!";
                    }
                } else {
                    alert("MetaMask is not installed. Please install MetaMask and try again.");
                    document.getElementById("metaMaskStatus").innerHTML = "MetaMask not detected!";
                }
            }

            // Connect MetaMask on page load/refresh
            window.onload = connectMetaMask;
        </script>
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
                        <li><a class="active" href="seller_home.jsp">Home</a></li>
                        <li class="dropdown"><a  href="#"><span>Add</span> <i class="bi bi-chevron-down toggle-dropdown"></i></a>
                            <ul>
                              <li><a href="seller_add_account.jsp">Add Account</a></li>
                                
                                <li><a href="add_product.jsp">Add Product</a></li>
                                
                               
                            </ul>
                        </li>
                        <li class="dropdown"><a href="#"><span>View</span> <i class="bi bi-chevron-down toggle-dropdown"></i></a>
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

        <main class="main">
<section id="hero" class="hero section dark-background">

    <div id="hero-carousel" class="carousel slide carousel-fade" data-bs-ride="carousel" data-bs-interval="5000">

        <div class="carousel-item active">
            <img src="assets/img/hero-carousel/seller.jpg" alt="">
            <div class="carousel-container">
                <h2>Sell Your Products with Confidence</h2>
                <p>List and manage your products effortlessly on our platform.
                    Showcase a wide range of items, update details in real-time, and attract buyers looking for trusted sellers.
                    Provide customers with verified and authentic products.</p>
                <a href="#seller-dashboard" class="btn-get-started">Start Selling</a>
            </div>
        </div><!-- End Carousel Item -->

        <div class="carousel-item">
            <img src="assets/img/hero-carousel/e-commerece.jpg" alt="">
            <div class="carousel-container">
                <h2>Expand Your Customer Reach</h2>
                <p>Connect with a larger audience and increase sales by offering your products on our secure platform.
                    Gain trust through blockchain-based product verification and ensure authenticity.
                    Build lasting customer relationships with a seamless selling experience.</p>
                <a href="#seller-dashboard" class="btn-get-started">Start Selling</a>
            </div>
        </div><!-- End Carousel Item -->

        <div class="carousel-item">
            <img src="assets/img/hero-carousel/seller5.jpg" alt="">
            <div class="carousel-container">
                <h2>Manage Orders with Ease</h2>
                <p>Track and manage customer orders effortlessly from a centralized dashboard.
                    Receive instant notifications, update order statuses, and ensure timely deliveries.
                    Offer reliable service and maintain high customer satisfaction.</p>
                <a href="#seller-dashboard" class="btn-get-started">Start Selling</a>
            </div>
        </div><!-- End Carousel Item -->

        <a class="carousel-control-prev" href="#hero-carousel" role="button" data-bs-slide="prev">
            <span class="carousel-control-prev-icon bi bi-chevron-left" aria-hidden="true"></span>
        </a>

        <a class="carousel-control-next" href="#hero-carousel" role="button" data-bs-slide="next">
            <span class="carousel-control-next-icon bi bi-chevron-right" aria-hidden="true"></span>
        </a>

        <ol class="carousel-indicators"></ol>

    </div>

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

        



<!-- About Section -->
<section id="about-seller" class="about section">

  <!-- Section Title -->
  <div class="container section-title" data-aos="fade-up">
    <h2>About Sellers</h2>
    <p>Empowering service providers with a seamless platform to connect with customers, manage bookings, and grow their business efficiently.</p>
  </div><!-- End Section Title -->

  <div class="container">

    <div class="row gy-3">

      <div class="col-lg-6" data-aos="fade-up" data-aos-delay="100">
        <img src="assets/img/p4.jpg" alt="" class="img-fluid">
      </div>

      <div class="col-lg-6 d-flex flex-column justify-content-center" data-aos="fade-up" data-aos-delay="200">
        <div class="about-content ps-0 ps-lg-3">
          <h3>Expand Your Reach and Boost Your Business</h3>
          <p class="fst-italic">
            Our service booking platform provides sellers with the tools they need to showcase their expertise, attract customers, and efficiently manage service requests.
          </p>
          <ul>
            <li>
              <div>
                <h4>Effortless Service Management</h4>
                <p>List your services, update availability, and manage customer bookings in real time with an easy-to-use dashboard.</p>
              </div>
            </li>
            <li>
              <div>
                <h4>Grow Your Customer Base</h4>
                <p>Reach a wider audience and increase your service bookings by connecting with users looking for trusted professionals.</p>
              </div>
            </li>
            <li>
              <div>
                <h4>Secure Payments & Insights</h4>
                <p>Receive secure payments, track earnings, and gain valuable insights into your performance through analytics and reports.</p>
              </div>
            </li>
          </ul>
        </div>

      </div>
    </div>

  </div>

</section><!-- /About Sellers Section -->






   <!-- Services Section -->
<section id="seller-products" class="products section">

  <!-- Section Title -->
  <div class="container section-title" data-aos="fade-up">
    <h2>Seller Dashboard</h2>
    <p>Manage and list products securely using blockchain-based authentication.</p>
  </div><!-- End Section Title -->

  <div class="container">

    <div class="row g-5">

      <div class="col-lg-6" data-aos="fade-up" data-aos-delay="100">
        <div class="product-item item-cyan position-relative">
          <i class="bi bi-box-seam icon"></i>
          <div>
            <h3>Add Products</h3>
            <p>Upload and manage your products with detailed descriptions, pricing, and blockchain verification.</p>
          </div>
        </div>
      </div><!-- End Product Item -->

      <div class="col-lg-6" data-aos="fade-up" data-aos-delay="200">
        <div class="product-item item-orange position-relative">
          <i class="bi bi-list-check icon"></i>
          <div>
            <h3>Manage Inventory</h3>
            <p>View, update, or remove listed products to maintain an up-to-date catalog for buyers.</p>
          </div>
        </div>
      </div><!-- End Product Item -->

      <div class="col-lg-6" data-aos="fade-up" data-aos-delay="300">
        <div class="product-item item-teal position-relative">
          <i class="bi bi-receipt icon"></i>
          <div>
            <h3>Order Management</h3>
            <p>Track and manage customer orders efficiently with real-time status updates.</p>
          </div>
        </div>
      </div><!-- End Product Item -->

      <div class="col-lg-6" data-aos="fade-up" data-aos-delay="400">
        <div class="product-item item-red position-relative">
          <i class="bi bi-bar-chart icon"></i>
          <div>
            <h3>Sales Analytics</h3>
            <p>Monitor sales performance and customer interactions through analytics and reports.</p>
          </div>
        </div>
      </div><!-- End Product Item -->

    </div>

  </div>

</section><!-- /Seller Products Section -->


    <!-- Features Section -->
    
  
    <!-- Contact Section -->
    <section id="contact" class="contact section">

      <!-- Section Title -->
      <div class="container section-title" data-aos="fade-up">
        <h2>Contact</h2>
        <p>We're here to assist you! Whether you have questions about our services, need help with a booking our team is ready to help. </p>
      </div><!-- End Section Title -->

      <div class="container" data-aos="fade-up" data-aos-delay="100">

        <div class="row gy-4">

          <div class="col-lg-6">

            <div class="row gy-4">
              <div class="col-md-6">
                <div class="info-item" data-aos="fade" data-aos-delay="200">
                  <i class="bi bi-geo-alt"></i>
                  <h3>Address</h3>
                  <p>Chennai Central,</p>
                  <p>Anna Salai, Chennai, 600003.</p>
                </div>
              </div><!-- End Info Item -->

              <div class="col-md-6">
                <div class="info-item" data-aos="fade" data-aos-delay="300">
                  <i class="bi bi-telephone"></i>
                  <h3>Call Us</h3>
                  <p>+91 98765 43210</p>
                  <p>+91 88444 55578</p>
                </div>
              </div><!-- End Info Item -->

              <div class="col-md-6">
                <div class="info-item" data-aos="fade" data-aos-delay="400">
                  <i class="bi bi-envelope"></i>
                  <h3>Email Us</h3>
                  <p>info@servicebooking.com</p>
                  <p>contact@service.com</p>
                </div>
              </div><!-- End Info Item -->

              <div class="col-md-6">
                <div class="info-item" data-aos="fade" data-aos-delay="500">
                  <i class="bi bi-clock"></i>
                  <h3>Open Hours</h3>
                  <p>Monday - Friday</p>
                  <p>9:00AM - 05:00PM</p>
                </div>
              </div><!-- End Info Item -->

            </div>

          </div>

          <div class="col-lg-6">
            <form action="forms/contact.php" method="post" class="php-email-form" data-aos="fade-up" data-aos-delay="200">
              <div class="row gy-4">

                <div class="col-md-6">
                  <input type="text" name="name" class="form-control" placeholder="Your Name" required="">
                </div>

                <div class="col-md-6 ">
                  <input type="email" class="form-control" name="email" placeholder="Your Email" required="">
                </div>

                <div class="col-12">
                  <input type="text" class="form-control" name="subject" placeholder="Subject" required="">
                </div>

                <div class="col-12">
                  <textarea class="form-control" name="message" rows="6" placeholder="Message" required=""></textarea>
                </div>

                <div class="col-12 text-center">
                  <div class="loading">Loading</div>
                  <div class="error-message"></div>
                  <div class="sent-message">Your message has been sent. Thank you!</div>

                  <button type="submit">Send Message</button>
                </div>

              </div>
            </form>
          </div><!-- End Contact Form -->

        </div>

      </div>

    </section><!-- /Contact Section -->

  </main>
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