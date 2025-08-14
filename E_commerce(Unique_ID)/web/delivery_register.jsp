
<!DOCTYPE html>
<html lang="en">

    <head>
        <meta charset="utf-8">
        <meta content="width=device-width, initial-scale=1.0" name="viewport">
        <title>fake app</title>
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
        <script src="https://api.tomtom.com/maps-sdk-for-web/cdn/5.x/5.64.0/services/services-web.min.js"></script>        
        <script  src="https://maps.googleapis.com/maps/api/js?key=AIzaSyBOU-GKNx-YL5o-b8cvlqgyn0rso6iQtUk&callback=showlocation"
        type="text/javascript"></script> 
        <link href="assets/css/util.css" rel="stylesheet">
        <link href="assets/css/form.css" rel="stylesheet">
        <script src="assets/js/form.js"></script>
        <script src="assets/js/location.js"></script>

    </head>
<style>
        .hero .carousel{
            min-height: 60vh;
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
            
          <li><a href="index.html" >Home</a></li>
          
          
          <li class="dropdown"><a href="#"><span>User</span> <i class="bi bi-chevron-down toggle-dropdown"></i></a>
            <ul>
              <li><a href="user_register.jsp">Register</a></li>
              
              <li><a href="user_login.jsp">Login</a></li>
              
            </ul>
          </li>
          <li class="dropdown"><a href="#"><span>Seller</span> <i class="bi bi-chevron-down toggle-dropdown"></i></a>
            <ul>
              <li><a href="seller_register.jsp">Register</a></li>
              
              <li><a href="seller_login.jsp">Login</a></li>
             
            </ul>
          </li>
          <li class="dropdown"><a class="active" href="#"><span>Deliever</span> <i class="bi bi-chevron-down toggle-dropdown"></i></a>
            <ul>
              <li><a href="delivery_register.jsp">Register</a></li>
              
              <li><a href="delivery_login.jsp">Login</a></li>
             
            </ul>
          </li>
           <li><a href="admin_log.jsp">Admin</a></li>
          <li><a href="#about">About</a></li>
          <li><a href="#services">Services</a></li>          
         
          
        </ul>
        <i class="mobile-nav-toggle d-xl-none bi bi-list"></i>
      </nav>


            </div>
        </header>


        <section id="hero" class="hero section dark-background">
            <div id="hero-carousel" class="carousel slide carousel-fade" data-bs-ride="carousel" data-bs-interval="5000">
                <div class="carousel-item active">
                    <img src="assets/img/hero-carousel/form.jpg" alt="">
                    <div class="carousel-container">
                        
                    </div>
                </div>
            </div>
        </section>


        <div class="limiter">
            <div class="container-login100">
                <div class="wrap-login100">
                    <div class="login100-form-title" style="background-image: url(assets/img/hero-carousel/bg-01.jpg);">
                        <span class="login100-form-title-1">
                          registration
                        </span>
                    </div>

                    <form class="login100-form validate-form" action="delivery_reg" enctype="multipart/form-data" method="post" onsubmit="return Validate_Data(true)">
                        <div class="wrap-input100 validate-input m-b-26" data-validate="Username is required">
                            <span class="label-input100">Username</span>
                            <input class="input100" type="text" id="username" name="D_Name" placeholder="Enter username">
                            <span class="focus-input100"></span>
                        </div>

                        <div class="wrap-input100 validate-input m-b-26" data-validate="Mail is required">
                            <span class="label-input100">Mail</span>
                            <input class="input100" ttype="text" id="mail" name="D_email" placeholder="Enter Mail">
                            <span class="focus-input100"></span>
                        </div>

                        <div class="wrap-input100 validate-input m-b-26" data-validate="Username is required">
                            <span class="label-input100">Mobile</span>
                            <input class="input100" type="number" id="Mobile" name="phone" placeholder="Enter Mobile Number">
                            <span class="focus-input100"></span>
                        </div>


                        <div class="wrap-input100 validate-input m-b-18" data-validate = "Password is required">
                            <span class="label-input100">Password</span>
                            <input class="input100" type="password" id="Password" name="password" placeholder="Enter password">
                            <span class="focus-input100"></span>
                        </div>

                        <div class="wrap-input100 validate-input m-b-18" data-validate = "Password is required">
                            <span class="label-input100">Confrim Password</span>
                            <input class="input100" type="password" id="Password" name="confirm_password" placeholder="Enter password">
                            <span class="focus-input100"></span>
                        </div>
                        <div class="wrap-input100 validate-input m-b-26" data-validate="Username is required">
                            <span class="label-input100">Gender</span>
                            <input class="lable" type="radio" id="male" name="gender" value="Male">
                            <label for="male" class="radio-label">Male</label>
                              <input type="radio" id="female" name="gender" value="Female">
                                        <label for="female" class="radio-label">Female</label>
                                        <input type="radio" id="other" name="gender" value="Other">
                                        <label for="other" class="radio-label">Other</label>                            
                            <span class="focus-input100"></span>
                        </div>

                        <div class="wrap-input100 validate-input m-b-26" data-validate="Username is required">
                            <span class="label-input100">Date Of Birth</span>
                            <input class="input100" type="date" id="DOB" name="dob" >
                            <span class="focus-input100"></span>
                        </div>
                        
                       
                        <div class="wrap-input100 validate-input m-b-26" data-validate="Username is required">
                            <span class="label-input100">Address</span>
                            <input class="input100" type="address" value="" name="address" >
                            <span class="focus-input100"></span>
                        </div>
                        
                       
                           
                         <div class="wrap-input100 validate-input m-b-26" data-validate="Username is required">
                            <span class="label-input100">Image</span>
                            <input class="input100" type="file" id="image" name="image" >
                            <span class="focus-input100"></span>
                        </div>
                        



                        <div class="container-login100-form-btn">
                            <button class="login100-form-btn">
                                Register
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </div>



        <script>
            function Validate_Data() {
                // Username Validation
                var Username = document.getElementById("D_Name").value;
                if (!Username.match(/^[a-zA-Z ]+$/)) {
                    alert("Username should contain only letters and spaces");
                    return false;
                }

                // Email Validation
                var Mail = document.getElementById("D_email").value;
                var filter = /^([a-zA-Z0-9_\.\-])+\@(([a-zA-Z0-9\-])+\.)+([a-zA-Z]{2,4})+$/;
                if (!filter.test(Mail)) {
                    alert("Invalid email format");
                    return false;
                }

                // Mobile Number Validation
                var Mobile = document.getElementById("phone").value;
                if (!(Mobile.length === 10 && /^[6-9]/.test(Mobile))) {
                    alert("Mobile number must be 10 digits and start with 6, 7, 8, or 9");
                    return false;
                }

                // Password Validation
                var Password = document.getElementById("password").value;
                if (Password.length < 6) {
                    alert("Password must be at least 6 characters long");
                    return false;
                }

                // Gender Validation
                var Gender = document.querySelector('input[name="gender"]:checked');
                if (!Gender) {
                    alert("Please select a gender");
                    return false;
                }

                // Date of Birth Validation
                var DOB = document.getElementById("dob").value;
                if (!DOB) {
                    alert("Please enter your date of birth");
                    return false;
                }

                // Age Validation
                var Age = document.getElementById("Age").value;
                if (Age < 0 || Age > 120 || Age === "") {
                    alert("Please enter a valid age between 0 and 120");
                    return false;
                }

                // State and City Validation
                var State = document.getElementById("State").value;
                var City = document.getElementById("City").value;
                if (!State.match(/^[a-zA-Z\s]+$/)) {
                    alert("State should contain only letters and spaces");
                    return false;
                }
                if (!City.match(/^[a-zA-Z\s]+$/)) {
                    alert("City should contain only letters and spaces");
                    return false;
                }

                // Address Validation
                var Address = document.getElementById("loc1").value;
                if (Address === "") {
                    alert("Please enter your address");
                    return false;
                }

                // Image Upload Validation
                var image = document.getElementById("image").value;
                if (image === "") {
                    alert("Please upload an image");
                    return false;
                }

                return true;
            }
        </script>
                            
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


        <a href="#" id="scroll-top" class="scroll-top d-flex align-items-center justify-content-center"><i class="bi bi-arrow-up-short"></i></a>

        <!-- Preloader -->
        <div id="preloader"></div>


        <!-- Main JS File -->
        <script src="assets/js/main.js"></script>  


        <script  src="https://maps.googleapis.com/maps/api/js?key=AIzaSyBOU-GKNx-YL5o-b8cvlqgyn0rso6iQtUk&callback=showlocation"
        type="text/javascript"></script> 
    </body>
</html>
