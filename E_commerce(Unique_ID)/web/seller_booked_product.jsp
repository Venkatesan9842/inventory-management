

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

        .complete {
            background-color: #dd9fd1;
            padding: 10px 20px;
            font-size: 16px;
            border-radius: 5px;
            border: none;
            margin-left: 15px;
            cursor: pointer;
            transition: background-color 2.5s ease; /* Smooth transition for background color */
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
                ResultSet userResult = db.Select("SELECT * FROM seller_register WHERE S_ID='" + id + "' AND S_email='" + Email + "'");

                if (userResult.next()) {
        %>
        
           <section id="hero" class="hero section dark-background">

    <div id="hero-carousel" class="carousel slide carousel-fade" data-bs-ride="carousel" data-bs-interval="5000">

        <div class="carousel-item active">
            <img src="assets/img/hero-carousel/e-commerece.jpg" alt="">
            <div class="carousel-container">
                <h2>Sell Your Products with Confidence</h2>
                <p>List and manage your products effortlessly on our platform.
                    Showcase a wide range of items, update details in real-time, and attract buyers looking for trusted sellers.
                    Provide customers with verified and authentic products.</p>
                <a href="#seller-dashboard" class="btn-get-started">Start Selling</a>
            </div>
        </div><!-- End Carousel Item -->

        <div class="carousel-item">
            <img src="assets/img/hero-carousel/seller.jpg" alt="">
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
            <h2 class="header-title">View Booked Product details</h2>      
            <%
                ResultSet ts = db.Select("SELECT * FROM add_product WHERE S_ID='" + id + "' and status1 = 'YES'");
                while (ts.next()) {
            %>

            <div class="card1">
                <!-- Image Section -->
                <div class="card1-image">
                    <img src="servlet_2.jsp?product_id=<%= ts.getInt("product_id")%>" alt="Service Image">

                </div>
                <!-- Content Section -->
                <div class="card1-content">

                    <p><strong>Product Name:</strong> <%= ts.getString("Product_Name")%></p>

                    <p><strong>Product Description</strong> <%= ts.getString("Description")%></p>

                    <p><strong>Total Price:</strong> <%= ts.getString("Price")%></p>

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
        </main>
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