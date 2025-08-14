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
        /* Styling for the booking page */
       
        h1 {
            color: #333;
            text-align: center;
            margin-bottom: 20px;
        }

        .container1 {
            width: 100%;
            max-width: 600px;
            padding: 20px;
            background-color: #ffffff;
            border-radius: 8px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.2);
            margin: 20px auto;
        }

        .service-details {
            padding: 20px;
            background-color: #f4f4f4;
            border-radius: 8px;
            margin-top: 20px;
        }

        label {
            display: block;
            font-size: 14px;
            color: #555;
            margin: 10px 0 5px;
        }

        input[type="text"], input[type="number"],input[type="password"] {
            width: calc(100% - 22px);
            padding: 10px;
            font-size: 16px;
            border: 1px solid #ddd;
            border-radius: 4px;
            margin-bottom: 15px;
        }

        .payment-button {
            background-color: #28a745;
            color: #ffffff;
            padding: 12px 20px;
            border: none;
            font-size: 16px;
            font-weight: bold;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s ease;
            display: block;
            width: 100%;
            text-align: center;
        }

        .payment-button:hover {
            background-color: #218838;
        }

        .alert {
            color: #b93f3f;
            font-size: 16px;
            font-weight: bold;
            text-align: center;
        }

        .welcome-message {
            font-size: 18px;
            font-weight: bold;
            color: #333;
            text-align: center;
            margin-bottom: 20px;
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
                 <h2>Confirm Your Order</h2>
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
    
  
                
        <div class="container1">
       

        <%
            Integer id = (Integer) session.getAttribute("U_Id");
        String Email = (String) session.getAttribute("User");
        
       

            if (id != null && Email != null) {
                try {
                    DbConnection db = new DbConnection();
                    ResultSet userResult = db.Select("SELECT * FROM user_register WHERE u_id='" + id + "' AND email='" + Email + "'");
                    if (userResult.next()) {
                        String Name = userResult.getString("Name");
                         String address = userResult.getString("address");
                          String email = userResult.getString("email");
                          String phone = userResult.getString("phone");
                          
                        
        %>
        
        <%
            ResultSet rs = db.Select("SELECT * FROM add_account WHERE u_id='" + id + "' AND Sts='YES' ");
            if (rs.next()) {
                String B_Name = rs.getString("B_Name");
                 String AC_NO = rs.getString("AC_NO");
                String A_id = rs.getString("A_id");
                 String IFSC = rs.getString("IFSC");
                 String Amount = rs.getString("Amount");
        %>
        
       
 <%
             String sellerID = request.getParameter("sellerID");
            ResultSet ts = db.Select("SELECT * FROM seller_add_account WHERE S_ID='" + sellerID + "' AND Sts='YES'");
            if (ts.next()) {
                String seller_ac_no = ts.getString("AC_NO");
                 String seller_IFSC = ts.getString("IFSC");                
                
        %>
        <%
            String product_id = request.getParameter("product_id");
            

            ResultSet serviceResult = db.Select("SELECT * FROM add_product WHERE product_id='" + product_id + "'");
            if (serviceResult.next()) {
                String Product_Name = serviceResult.getString("Product_Name");
                String Description = serviceResult.getString("Description");
                String Price = serviceResult.getString("Price");
           String S_address = serviceResult.getString("S_address");
            
           
                
        %>

        
        <div class="service-details">
            <form action="buy_product" method="POST"  enctype="Multipart/form-data">
                
                <input type="hidden" name="product_id" value="<%= product_id %>">
                
                  <input type="hidden" name="S_ID" value="<%= sellerID %>" readonly />
                  
                  <input type="hidden" name="seller_ac_no" value="<%= seller_ac_no %>" readonly />
                  
                  <input type="hidden" name="S_address" value="<%= S_address %>" readonly />

                <label for="Comp_Name">Product Owner Name:</label>
                <input type="text" name="Seller_oName" id="Seller_oName" value="<%= serviceResult.getString("Name") %>" readonly />

                <label for="Service_Name">Product Name:</label>
                <input type="text" name="Product_Name" id="Product_Name" value="<%= Product_Name %>" readonly />

                <label for="amount">Payment Amount:</label>
                <input type="text" name="Price" id="Price" value="<%= Price %>" readonly />
                
                 <label for="amount">B_Name :</label>
                <input type="text" name="B_Name" id="B_Name" value="<%= B_Name %>" readonly />
                
                <label for="amount">IFSC Type:</label>
                <input type="text" name="IFSC" id="IFSC" value="<%= IFSC %>" readonly />                               
                
                <label for="amount">Account Number:</label>
                <input type="text" name="AC_NO" id="AC_NO" value="<%= AC_NO %>" readonly />
                
                  <input type="hidden" name="A_id" value="<%= A_id %>" />
                
                <label for="amount">PIN:</label>
                <input type="Password" name="Pin" id="Pin" value="" />
                
                
                
                
                
                <input type="hidden" name="u_id" value="<%= id %>" readonly />
                
                <input type="hidden" name="User_Name" value="<%= Name %>" readonly />
                 
                <input type="hidden" name="User_address" value="<%= address %>" readonly />
                
                <input type="hidden" name="User_email" value="<%= email %>" readonly />
                
                
                  <input type="hidden" name="user_total_amount" value="<%= Amount %>" readonly />
                
              
                
               
                
                <input type="hidden" name="Description" value="<%= Description %>" readonly />
                
                <input type="hidden" name="User_Mobile" value="<%= phone %>" readonly />
                
                       
                         
                <button class="payment-button" type="submit">Proceed to Payment</button>
            </form>
        </div>
                
                
                
                <script>
    async function makeSmartTransaction() {
        try {
            // Check if MetaMask is installed
            if (typeof window.ethereum === 'undefined') {
                alert("Please install MetaMask to continue.");
                return;
            }

            // Connect to MetaMask
            const web3 = new Web3(window.ethereum);
            await window.ethereum.enable();

            // Define contract address and ABI
            const contractAddress = "0xd9145CCE52D386f254917e481eB44e9943F39138"; // Replace with your real address
            const abi = [
                {
                    "inputs": [
                        { "internalType": "string", "name": "_ownerName", "type": "string" },
                        { "internalType": "string", "name": "_productName", "type": "string" },
                        { "internalType": "string", "name": "_price", "type": "string" },
                        { "internalType": "string", "name": "_bankName", "type": "string" },
                        { "internalType": "string", "name": "_ifsc", "type": "string" },
                        { "internalType": "string", "name": "_accountNo", "type": "string" }
                    ],
                    "name": "makePayment",
                    "outputs": [],
                    "stateMutability": "nonpayable",
                    "type": "function"
                }
            ];

            const contract = new web3.eth.Contract(abi, contractAddress);

            // Get the connected account
            const accounts = await web3.eth.getAccounts();

            // Collect input values
            const ownerName = document.getElementById('Seller_oName').value;
            const productName = document.getElementById('Product_Name').value;
            const price = document.getElementById('Price').value;
            const bankName = document.getElementById('B_Name').value;
            const ifsc = document.getElementById('IFSC').value;
            const accountNo = document.getElementById('AC_NO').value;

            // Call smart contract method
            await contract.methods.makePayment(
                ownerName,
                productName,
                price,
                bankName,
                ifsc,
                accountNo
            ).send({ from: accounts[0] });

            alert("Transaction successful on blockchain!");

        } catch (err) {
            console.error("Blockchain Error:", err);
            alert("Blockchain transaction failed.");
        }
    }

    // Handle form submission
    document.querySelector('form').addEventListener('submit', async function (event) {
        event.preventDefault(); // Stop normal form submit

        await makeSmartTransaction(); // Interact with blockchain

        this.submit(); // Then submit the form to your server
    });
</script>

</main>
      <%
            }
            } else {
                out.println("<p class='alert'>Add Service Company Account To Receive Money.</p>");
            }
        %>

        <%
            } else {
                out.println("<p class='alert'>Add User Account To Book Service.</p>");
            }
            }
        } catch (Exception e) {
            out.println("<p class='alert'>Error: " + e.getMessage() + "</p>");
        }
        } else {
            session.setAttribute("msg", "Session Out Please Login.");
            response.sendRedirect("error.jsp");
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