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
        <script src="https://api.tomtom.com/maps-sdk-for-web/cdn/5.x/5.64.0/services/services-web.min.js"></script>        
        <script  src="https://maps.googleapis.com/maps/api/js?key=AIzaSyBOU-GKNx-YL5o-b8cvlqgyn0rso6iQtUk&callback=showlocation"
        type="text/javascript"></script> 

        <!-- Main CSS File -->
        <link href="assets/css/main.css" rel="stylesheet">
        <link href="assets/css/form.css" rel="stylesheet">
         <link href="assets/css/util.css" rel="stylesheet">
       
        <script src="assets/js/form.js"></script>
        <script src="assets/js/location.js"></script>

<script src="https://cdn.jsdelivr.net/npm/web3/dist/web3.min.js"></script>
    </head>
    <style>
        select{
            word-wrap: normal;
  width: 100%;
  background: transparent;
  padding: 7px;
  margin: 8px 0px 20px 0px;
  border-radius: 5px;
        }
        .hero .carousel{
            min-height: 80vh;
        }
    </style>
        

        <header id="header" class="header d-flex align-items-center fixed-top">
            <div class="container-fluid container-xl position-relative d-flex align-items-center">

                <a href="index.html" class="logo d-flex align-items-center me-auto">
                    <!-- Uncomment the line below if you also wish to use an image logo -->
                    <!-- <img src="assets/img/logo.png" alt=""> -->
                    <h1 class="sitename"><span>Quick</span> Cart</h1>

                </a>

                
                
                 <nav id="navmenu" class="navmenu">
                    <ul>
                        <li><a href="seller_home.jsp">Home</a></li>
                        <li class="dropdown"><a class="active" href="#"><span>Add</span> <i class="bi bi-chevron-down toggle-dropdown"></i></a>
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
                DbConnection db = new DbConnection();
                Integer id = (Integer) session.getAttribute("U_Id");
                String name = (String) session.getAttribute("User");
                session.setAttribute("U_Id", id);
                session.setAttribute("User", name);
                ResultSet rs = db.Select("Select * from seller_register where S_ID='" + id + "' ");
                while (rs.next()) {
            %>
            
           <div id="service">
       
       <div class="limiter">
            <div class="container-login100">
                <div class="wrap-login100">
                    <div class="login100-form-title" style="background-image: url(assets/img/hero-carousel/bg-01.jpg);">
                        <span class="login100-form-title-1">
                          add Product
                        </span>
                    </div>

                    <form class="login100-form validate-form" id="addblockchain" action="add_product" enctype="multipart/form-data" method="post" onsubmit="return Validate_Data(true)">
                       
                        <div class="wrap-input100 validate-input m-b-26" data-validate="Product Name is required">
                            <span class="label-input100">Product Name</span>
                            <input class="input100" type="text" id="productname" name="Product_Name" placeholder="Enter Product  Name">
                            <span class="focus-input100"></span>
                        </div>

                        <div class="wrap-input100 validate-input m-b-26" data-validate="Username is required">
                            <span class="label-input100"> Description</span>
                            <input class="input100" type="text-area" id="description" name="Description" placeholder="Enter  Description">
                            <span class="focus-input100"></span>
                        </div>


                        <div class="wrap-input100 validate-input m-b-18" data-validate = "Password is required">
                            <span class="label-input100">Price</span>
                            <input class="input100" type="number" id="price" name="Price"  oninput="calculateServiceCharge()" placeholder="Enter Price">
                            <span class="focus-input100"></span>
                        </div>

                        

                        <div class="wrap-input100 validate-input m-b-26" data-validate="Username is required">
                            <span class="label-input100">Product Image</span>
                            <input class="input100" type="file" id="image" name="Image1">
                            <span class="focus-input100"></span>
                        </div>
                        
                       
                <input type="hidden" value="<%=rs.getString("S_Name")%>" id="Seller_Name" name="Name" readonly />
                <input type="hidden" value="<%=rs.getString("S_email")%>" id="Seller_email" name="email" readonly />
                <input type="hidden" value="<%=rs.getString("S_ID")%>" id="S_Number" name="S_ID" readonly />
                    <input type="hidden" value="<%=rs.getString("address")%>" id="S_address" name="S_address" readonly />

                        <div class="container-login100-form-btn">
                            <button class="login100-form-btn">
                                Add Product
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </div>

   </div>
    <script>
    async function uploadProductToBlockchain() {
        try {
            // Check if MetaMask is installed
            if (typeof window.ethereum === 'undefined') {
                alert("Please install MetaMask to use this feature!");
                return;
            }

            // Initialize Web3
            const web3 = new Web3(window.ethereum);
            await window.ethereum.enable(); // Request MetaMask connection

            // Smart Contract Details
            const contractAddress = "0xd9145CCE52D386f254917e481eB44e9943F39138"; // Replace with your contract address
            const abi = [
                {
                    "inputs": [
                        { "internalType": "string", "name": "_name", "type": "string" },
                        { "internalType": "string", "name": "_description", "type": "string" },
                        { "internalType": "uint256", "name": "_price", "type": "uint256" },
                        { "internalType": "string", "name": "_imageHash", "type": "string" },
                        { "internalType": "string", "name": "_sellerName", "type": "string" },
                        { "internalType": "string", "name": "_sellerEmail", "type": "string" },
                        { "internalType": "string", "name": "_S_Number", "type": "string" },
                        { "internalType": "string", "name": "_sellerAddress", "type": "string" }
                    ],
                    "name": "addProduct",
                    "outputs": [],
                    "stateMutability": "nonpayable",
                    "type": "function"
                }
            ];

            const contract = new web3.eth.Contract(abi, contractAddress);

            // Get the connected MetaMask account
            const accounts = await web3.eth.getAccounts();

            // Collect form data
            const productName = document.getElementById('productname').value;
            const description = document.getElementById('description').value;
            const price = document.getElementById('price').value;
            const imageHash = document.getElementById('image').value; // IPFS Hash or URL
            const sellerName = document.getElementById('Seller_Name').value;
            const sellerEmail = document.getElementById('Seller_email').value;
            const S_Number = document.getElementById('S_Number').value;
             const S_address = document.getElementById('S_address').value;

            // Call the smart contract function
            await contract.methods.addProduct(
                productName,
                description,
                price,
                imageHash,
                sellerName,
                sellerEmail,
                S_Number,
                S_address
            ).send({ from: accounts[0] });

            alert("Product successfully uploaded to the blockchain!");

        } catch (error) {
            console.error("Blockchain Error:", error);
            alert("Failed to upload product to the blockchain.");
        }
    }

    // Handle form submission
    document.getElementById('addblockchain').onsubmit = async function (event) {
        event.preventDefault(); // Prevent default form submission

        // Upload product to the blockchain
        await uploadProductToBlockchain();

        // Submit form data to the server if needed
        this.submit();
    };
</script>

    
<script>
    function calculateServiceCharge() {
        // Get input fields
        const priceField = document.getElementById('price');
        const serviceChargeField = document.getElementById('service-charge');
        const totalField = document.getElementById('total');

        // Get the entered price
        const price = parseFloat(priceField.value) || 0;

        // Calculate 2% service charge
        const serviceCharge = (price * 2) / 100;

        // Update the fields
        serviceChargeField.value = serviceCharge.toFixed(2); // Display service charge
        totalField.value = (price + serviceCharge).toFixed(2); // Display total
    }
</script>
    
      </form>
            <% } %>
      
     <script  src="https://maps.googleapis.com/maps/api/js?key=AIzaSyBOU-GKNx-YL5o-b8cvlqgyn0rso6iQtUk&callback=showlocation"
        type="text/javascript"></script> 
            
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