<%@page import="java.util.Calendar"%>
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





        <link rel="stylesheet" href="dashboard/assets/vendors/feather/feather.css">
        <link rel="stylesheet" href="dashboard/assets/vendors/ti-icons/css/themify-icons.css">
        <link rel="stylesheet" href="dashboard/assets/vendors/css/vendor.bundle.base.css">
        <link rel="stylesheet" href="dashboard/assets/vendors/font-awesome/css/font-awesome.min.css">
        <link rel="stylesheet" href="dashboard/assets/vendors/mdi/css/materialdesignicons.min.css">
        <!-- endinject -->
        <!-- Plugin css for this page -->
        <!-- <link rel="stylesheet" href="assets/vendors/datatables.net-bs4/dataTables.bootstrap4.css"> -->
        <link rel="stylesheet" href="dashboard/assets/vendors/datatables.net-bs5/dataTables.bootstrap5.css">
        <link rel="stylesheet" href="dashboard/assets/vendors/ti-icons/css/themify-icons.css">
        <link rel="stylesheet" type="text/css" href="assets/js/select.dataTables.min.css">
        <!-- End plugin css for this page -->
        <!-- inject:css -->
        <link rel="stylesheet" href="dashboard/assets/css/style.css">
        <!-- endinject -->
        <link rel="shortcut icon" href="dashboard/assets/images/favicon.png" />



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
        .main-panel{
            width: 100%;
        }
        a{
            text-decoration: none;
        }
        .footer{
            background-color: #000;
        }


    </style>

    <body class="index-page">



        <%
            Integer id = (Integer) session.getAttribute("U_Id");
            String name = (String) session.getAttribute("User");
            session.setAttribute("U_Id", id);
            session.setAttribute("User", name);
            DbConnection db = new DbConnection();
            System.out.println(id + "," + name);
            ResultSet rs = db.Select("select * from seller_register where S_ID='" + id + "' and S_email='" + name + "'");
            if (rs.next()) {
                String Name = rs.getString("S_Name");
                String address = rs.getString("address");
                String phone = rs.getString("phone");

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
                        <li><a  href="seller_home.jsp">Home</a></li>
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
                        <li><a class="active" href="Seller_Dashboard.jsp">Profile</a></li>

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


            <%            String msg = (String) session.getAttribute("msg");
                if (msg != null) {
            %>
            <script> alert("<%=msg%>");</script>
            <%
                }
                session.removeAttribute("msg");
            %>




            <div class="container-scroller">

                <!-- partial:partials/_navbar.html -->

                <!-- partial -->
                <div class="container-fluid page-body-wrapper">
                    <!-- partial:partials/_sidebar.html -->

                    <!-- partial -->
                    <div class="main-panel">
                        <div class="content-wrapper">
                            <div class="row">
                                <div class="col-md-12 grid-margin">
                                    <div class="row">
                                        <div class="col-12 col-xl-8 mb-4 mb-xl-0">
                                            <h3 class="font-weight-bold">Welcome <%=Name%></h3>

                                        </div>
                                        <div class="col-12 col-xl-4">
                                            <div class="justify-content-end d-flex">
                                                <div class="dropdown flex-md-grow-1 flex-xl-grow-0">
                                                    <form method="get" action="">
                                                        <input type="hidden" name="S_ID" value="<%= id%>">
                                                        <input type="hidden" name="filter" id="filterInput">

                                                        <button class="btn btn-sm btn-light bg-white dropdown-toggle" type="button"
                                                                id="dropdownMenuDate2" data-bs-toggle="dropdown"
                                                                aria-haspopup="true" aria-expanded="true">
                                                            <i class="mdi mdi-calendar"></i> 
                                                            <%-- Optional: Display the current selected filter name --%>
                                                            <%= request.getParameter("filter") == null ? "Today" : request.getParameter("filter")%>
                                                        </button>

                                                        <div class="dropdown-menu dropdown-menu-right" aria-labelledby="dropdownMenuDate2">
                                                            <button class="dropdown-item" type="submit" onclick="document.getElementById('filterInput').value = 'Jan-Mar'">January - March</button>
                                                            <button class="dropdown-item" type="submit" onclick="document.getElementById('filterInput').value = 'Apr-Jun'">April - June</button>
                                                            <button class="dropdown-item" type="submit" onclick="document.getElementById('filterInput').value = 'Jul-Sep'">July - September</button>
                                                            <button class="dropdown-item" type="submit" onclick="document.getElementById('filterInput').value = 'Oct-Dec'">October - December</button>
                                                            <button class="dropdown-item" type="submit" onclick="document.getElementById('filterInput').value = 'Today'">Today</button>
                                                        </div>
                                                    </form>
                                                </div>
                                            </div>
                                        </div>

                                    </div>
                                </div>
                            </div>

                            <%
                                DbConnection db1 = new DbConnection();

                                String selectedFilter = request.getParameter("filter");
                                if (selectedFilter == null) {
                                    selectedFilter = "today";
                                }

                                java.text.SimpleDateFormat sdf = new java.text.SimpleDateFormat("yyyy-MM-dd");
                                java.util.Calendar cal = java.util.Calendar.getInstance();

                                String startDate = "", endDate = "";

                                switch (selectedFilter) {
                                    case "Today":
                                        String today = sdf.format(cal.getTime());
                                        startDate = today;
                                        endDate = today;
                                        break;
                                    case "Jan-Mar":
                                        startDate = cal.get(Calendar.YEAR) + "-01-01";
                                        endDate = cal.get(Calendar.YEAR) + "-03-31";
                                        break;
                                    case "Apr-Jun":
                                        startDate = cal.get(Calendar.YEAR) + "-04-01";
                                        endDate = cal.get(Calendar.YEAR) + "-06-30";
                                        break;
                                    case "Jul-Sep":
                                        startDate = cal.get(Calendar.YEAR) + "-07-01";
                                        endDate = cal.get(Calendar.YEAR) + "-09-30";
                                        break;
                                    case "Oct-Dec":
                                        startDate = cal.get(Calendar.YEAR) + "-10-01";
                                        endDate = cal.get(Calendar.YEAR) + "-12-31";
                                        break;
                                }

                                String dateCondition = "AND DATE(Date) BETWEEN '" + startDate + "' AND '" + endDate + "'";

                                // 1. Bookings Count
                                String countQuery = "SELECT COUNT(*) AS range_count FROM booked_product WHERE S_ID='" + id + "' " + dateCondition;
                                ResultSet rs1 = db1.Select(countQuery);
                                int rangeBookedCount = 0;
                                if (rs1.next()) {
                                    rangeBookedCount = rs1.getInt("range_count");
                                }

                                // 2. Total Amount
                                String amountQuery = "SELECT SUM(Price) AS total_amount FROM booked_product WHERE S_ID='" + id + "' " + dateCondition;
                                ResultSet rs2 = db1.Select(amountQuery);
                                double totalAmount = 0;
                                if (rs2.next()) {
                                    totalAmount = rs2.getDouble("total_amount");
                                }

                                // 3. Number of Products Sold
                                String productQuery = "SELECT COUNT(product_id) AS total_products FROM booked_product WHERE S_ID='" + id + "' " + dateCondition;
                                ResultSet rs3 = db1.Select(productQuery);
                                int totalProducts = 0;
                                if (rs3.next()) {
                                    totalProducts = rs3.getInt("total_products");
                                }

                                // 4. Number of Unique Customers
                                String customerQuery = "SELECT COUNT(DISTINCT u_id) AS total_customers FROM booked_product WHERE S_ID='" + id + "' " + dateCondition;
                                ResultSet rs4 = db1.Select(customerQuery);
                                int totalCustomers = 0;
                                if (rs4.next()) {
                                    totalCustomers = rs4.getInt("total_customers");
                                }


                            %>



                            <!-- Dashboard Info Cards -->
                            <div class="row">
                                <div class="col-md-6 grid-margin stretch-card">
                                    <div class="card tale-bg">
                                        <div class="card-people mt-auto">
                                            <img src="servlet_3.jsp?S_ID=<%= id%>" alt="people" height="350px;">
                                            <div class="weather-info">
                                                <div class="d-flex">
                                                    <div class="ms-2">
                                                        <h4 class="location font-weight-normal"><%= phone%></h4>
                                                        <h6 class="font-weight-normal"><%= address%></h6>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>

                                <div class="col-md-6 grid-margin transparent">
                                    <div class="row">
                                        <div class="col-md-6 mb-4 stretch-card transparent">
                                            <div class="card card-tale">
                                                <div class="card-body">
                                                    <p class="mb-4">Bookings (<%= selectedFilter.toUpperCase().replace("-", " ")%>)</p>
                                                    <p class="fs-30 mb-2"><%= rangeBookedCount%></p>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-6 mb-4 stretch-card transparent">
                                            <div class="card card-dark-blue">
                                                <div class="card-body">
                                                    <p class="mb-4">Total Amount</p>
                                                    <p class="fs-30 mb-2">&#8377;<%= totalAmount%></p>
                                                </div>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="row">
                                        <div class="col-md-6 mb-4 mb-lg-0 stretch-card transparent">
                                            <div class="card card-light-blue">
                                                <div class="card-body">
                                                    <p class="mb-4">Number of Products</p>
                                                    <p class="fs-30 mb-2"><%= totalProducts%></p>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-6 stretch-card transparent">
                                            <div class="card card-light-danger">
                                                <div class="card-body">
                                                    <p class="mb-4">Number of Customers</p>
                                                    <p class="fs-30 mb-2"><%= totalCustomers%></p>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>




                            <div class="row">
                                <div class="col-md-12 grid-margin stretch-card">
                                    <div class="card">
                                        <%

                                            String query = "SELECT product_id, COUNT(*) AS booking_count,Product_Name, MAX(Price) AS price, MAX(Date) AS last_booked_date "
                                                    + "FROM booked_product WHERE S_ID = '" + id + "' GROUP BY product_id ORDER BY booking_count DESC LIMIT 10";
                                            ResultSet ns = db.Select(query);
                                        %>

                                        <div class="card-body">
                                            <p class="card-title mb-0">Top Products</p>
                                            <div class="table-responsive">
                                                <table class="table table-striped table-borderless">
                                                    <thead>
                                                        <tr>
                                                            <th>Product</th>
                                                            <th>Price</th>
                                                            <th>Date</th>
                                                            <th>Status</th>
                                                        </tr>
                                                    </thead>
                                                    <tbody>
                                                        <%
                                                            while (ns.next()) {
                                                                String productId = ns.getString("Product_Name");
                                                                int bookingCount = ns.getInt("booking_count");
                                                                double price = ns.getDouble("price");
                                                                String date = ns.getString("last_booked_date");

                                                                String status = "Completed"; // static for demo
                                                                String badgeClass = "badge-success"; // adjust if needed
%>
                                                        <tr>
                                                            <td><%= productId%> (Booked <%= bookingCount%>x)</td>
                                                            <td class="font-weight-bold">&#8377;<%= price%></td>
                                                            <td><%= date%></td>
                                                            <td class="font-weight-medium">
                                                                <div class="badge <%= badgeClass%>"><%= status%></div>
                                                            </td>
                                                        </tr>
                                                        <%
                                                            }
                                                        %>
                                                    </tbody>
                                                </table>
                                            </div>
                                        </div>

                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>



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
        </div>  </div>


</footer>


<!-- Footer End -->
<%
    } else {
        session.setAttribute("msg", "Session Out Please Login");
        response.sendRedirect("farmer_home.jsp");
    }
%>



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






<!-- endinject -->
<!-- Plugin js for this page -->
<script src="dashboard/assets/vendors/chart.js/chart.umd.js"></script>
<script src="dashboard/assets/vendors/datatables.net/jquery.dataTables.js"></script>
<!-- <script src="assets/vendors/datatables.net-bs4/dataTables.bootstrap4.js"></script> -->
<script src="dashboard/assets/vendors/datatables.net-bs5/dataTables.bootstrap5.js"></script>
<script src="dashboard/assets/js/dataTables.select.min.js"></script>
<!-- End plugin js for this page -->
<!-- inject:js -->
<script src="dashboard/assets/js/off-canvas.js"></script>
<script src="dashboard/assets/js/template.js"></script>
<script src="dashboard/assets/js/settings.js"></script>
<script src="dashboard/assets/js/todolist.js"></script>
<!-- endinject -->
<!-- Custom js for this page-->
<script src="dashboard/assets/js/jquery.cookie.js" type="text/javascript"></script>
<script src="dashboard/assets/js/dashboard.js"></script>
<!-- <script src="assets/js/Chart.roundedBarCharts.js"></script> -->


<!-- Main JS File -->
<script src="assets/js/main.js"></script>

</body>

</html>