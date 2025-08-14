<%@page import="java.io.File"%>
<%@page import="org.apache.commons.io.FileUtils"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="Connection.DbConnection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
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
        <link href="assets/css/form.css" rel="stylesheet">
        <link href="assets/css/util.css" rel="stylesheet">
        <script src="https://cdnjs.cloudflare.com/ajax/libs/imask/3.4.0/imask.min.js"></script>

    </head>
       
        
    </head>
<style>
.container1 {
    max-width: 600px;
    background: #ffffff;
    padding: 30px 25px;
    margin: 50px auto;
    box-shadow: 0 4px 20px rgba(0, 0, 0, 0.15);
    border-radius: 12px;
    font-family: 'Georgia', serif;
}

/* Table Styling */
table {
    width: 100%;
    border-collapse: separate;
    border-spacing: 0 12px; /* Space between rows */
}

td {
    padding: 5px 10px;
    vertical-align: top;
    font-size: 16px;
    color: #333;
}

/* Input and Select Fields */
input, select {
    width: 100%;
    padding: 10px 12px;
    margin-top: 5px;
    border: 2px solid #000;
    border-radius: 6px;
    font-size: 15px;
    box-sizing: border-box;
}

input:focus, select:focus {
    border-color: #0C6E69;
    outline: none;
    box-shadow: 0 0 5px rgba(12, 110, 105, 0.4);
}

input[readonly] {
    background-color: #f0f0f0;
    color: #555;
    cursor: not-allowed;
}

/* Add Button Styling */
.ADD {
    background-color: #0C6E69;
    color: white;
    padding: 12px 20px;
    border: none;
    border-radius: 6px;
    width: 40%;
    font-size: 17px;
    cursor: pointer;
    transition: background-color 0.3s ease;
    margin: 30px auto 0 auto;
    display: block;
    text-align: center;
}

.ADD:hover {
    background-color: #095d5a;
}
</style>

<style>
.container-login100-form-btn {
    display: flex;
    justify-content: center;
    align-items: center;
    margin-top: 20px; /* optional spacing */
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
      <section id="hero" class="hero section dark-background">
    <div id="hero-carousel" class="carousel slide carousel-fade" data-bs-ride="carousel" data-bs-interval="5000">
        <div class="carousel-item active">
            <img src="assets/img/hero-carousel/addacc.jpg" alt="">
            <div class="carousel-container">
            <h2>Streamlined Payment Integration</h2>
            <p style="margin-top: 0;  margin-bottom: 1rem;">Set up your account to enable secure and efficient payment processing.
Add personal account details to ensure direct and hassle-free transactions.
Facilitate seamless payment collection for Seller provided to users.</p>
            <a href="#service" class="btn-get-started">Get Started</a>
          </div>
        </div>
    </div>
</section>
      
    <%
                                    Integer id=(Integer)session.getAttribute("U_Id");
                                    String name=(String)session.getAttribute("User");
                                                     session.setAttribute("U_Id",id);
                     session.setAttribute("User",name);
                                    DbConnection db=new DbConnection();
                                    System.out.println(id+","+name);
                                    ResultSet rs=db.Select("select * from seller_register where S_ID='"+id+"' and S_email='"+name+"'");
                                    if(rs.next())
                                    {
                                       
                                    
                                    %>
                
                                                <%
                  String msg=(String)session.getAttribute("msg");
                  if(msg!=null)
                  {
                                                %>
                  <div class="ab"> <font face="Comic sans MS" size="5" style="color: red" ><%=msg%></font></div>
                      
             
                                          <%  
                       session.removeAttribute("msg");
                  }
                  %>
    <!-- Topbar Start -->
 
   <div class="container1">
    <form action="seller_add_account" enctype="multipart/form-data" method="post" onsubmit="return Validate_Data(true)">
        <h2 style="font-family: Georgia; color: #0C6E69; text-align: center;">ADD ACCOUNT DETAILS</h2>
        <br><br>
        <table border="5" align="center">
            <input type="hidden" value="<%=rs.getInt("S_ID")%>" id="S_Name" name="S_ID" readonly />
            <tr><td><font face="Georgia" color="black">USER NAME:</font></td>
                <td><input type="text" value="<%=rs.getString("S_Name")%>" id="fname" name="S_Name" readonly></td></tr>
            <tr><td><font face="Georgia" color="black">MAIL ID:</font></td>
                <td><input type="text" value="<%=rs.getString("S_email")%>" id="mail" name="S_email" readonly></td></tr>
            <tr><td><font face="Georgia" color="black">MOBILE NO:</font></td>
                <td><input type="text" value="<%=rs.getString("phone")%>" id="con" name="phone" readonly></td></tr>
            <tr><td><font face="Georgia" color="black">ADDRESS:</font></td>
                <td><input type="text" value="<%=rs.getString("address")%>" id="ad" name="address" readonly></td></tr>
            <tr><td><font face="Georgia" color="black">Country:</font></td>
                <td><select id="country" name="country">
                    <option value="">Select a country</option>
                </select></td></tr>
            <tr><td><font face="Georgia" color="black">BANK NAME:</font></td>
                <td><select id="bn" name="B_Name">
                    <option value="">Select a bank</option>
                </select></td></tr>
            <tr><td><font face="Georgia" color="black">ACCOUNT NO:</font></td>
                <td><input type="text" id="ac" name="AC_NO"></td></tr>
            <tr><td><font face="Georgia" color="black">IFSC NO:</font></td>
                <td><input type="text" id="ifc" name="IFSC"></td></tr>
            <tr><td><font face="Georgia" color="black">PIN NO:</font></td>
                <td><input type="password" id="pin" name="PIN_NO"></td></tr>
        </table>

        <div class="container-login100-form-btn">
            <button class="login100-form-btn">
                Add Account
            </button>
        </div>
    </form>
</div>
       



    <!-- Footer Start -->
    
           <script>
        // Bank names by country
        var bankNamesByCountry = {
                 "India": [
                "State Bank of India",
                "HDFC Bank",
                "ICICI Bank",
                "Axis Bank",
                "Kotak Mahindra Bank",
                "IndusInd Bank",
                "Bank of Baroda",
                "Punjab National Bank",
                "Yes Bank",
                "IDFC First Bank",
                "Canara Bank",
                "Bank of India",
                "Central Bank of India",
                "Indian Bank",
                "Union Bank of India",
                "UCO Bank",
                "Bank of Maharashtra",
                "Punjab & Sind Bank",
                "Indian Overseas Bank",
                "RBL Bank",
                "Federal Bank",
                "South Indian Bank",
                "City Union Bank",
                "Dhanlaxmi Bank",
                "Karnataka Bank",
                "Karur Vysya Bank",
                "Lakshmi Vilas Bank",
                "Saraswat Bank",
                "Tamilnad Mercantile Bank",
                "Jammu & Kashmir Bank",
                "IDBI Bank",
                "United Bank of India",
                "Allahabad Bank",
                "Syndicate Bank",
                "Andhra Bank",
                "Corporation Bank",
                "Oriental Bank of Commerce"
            ],
            "USA": [
                "JPMorgan Chase",
                "Bank of America",
                "Wells Fargo",
                "Citibank",
                "U.S. Bank",
                "PNC Bank",
                "Capital One",
                "TD Bank",
                "BB&T",
                "SunTrust Bank",
                "Goldman Sachs",
                "Morgan Stanley",
                "American Express",
                "Charles Schwab",
                "Ally Bank",
                "State Street",
                "Fifth Third Bank",
                "HSBC USA",
                "KeyBank",
                "Huntington National Bank"
            ],
            "UK": [
                "HSBC",
                "Barclays",
                "Lloyds Bank",
                "NatWest",
                "Royal Bank of Scotland",
                "Standard Chartered",
                "Santander UK",
                "Nationwide Building Society",
                "TSB Bank",
                "Metro Bank",
                "The Co-operative Bank",
                "Virgin Money",
                "Yorkshire Bank",
                "Clydesdale Bank",
                "Tesco Bank",
                "Sainsbury's Bank",
                "Handelsbanken",
                "Investec",
                "Coutts",
                "Aldermore Bank"
            ],
            "Canada": [
                "Royal Bank of Canada",
                "Toronto-Dominion Bank",
                "Scotiabank",
                "Bank of Montreal",
                "Canadian Imperial Bank of Commerce",
                "National Bank of Canada",
                "HSBC Bank Canada",
                "Laurentian Bank of Canada",
                "Canadian Western Bank",
                "Equitable Bank"
            ],
            "Australia": [
                "Commonwealth Bank",
                "Westpac",
                "National Australia Bank",
                "ANZ Bank",
                "Macquarie Bank",
                "Bendigo and Adelaide Bank",
                "Suncorp Bank",
                "Bank of Queensland",
                "ME Bank",
                "AMP Bank"
            ],
            "Germany": [
                "Deutsche Bank",
                "Commerzbank",
                "KfW Bank",
                "DZ Bank",
                "HypoVereinsbank",
                "Bayerische Landesbank",
                "Landesbank Baden-Württemberg",
                "Norddeutsche Landesbank",
                "Helaba",
                "Hamburg Commercial Bank"
            ],
            "France": [
                "BNP Paribas",
                "Crédit Agricole",
                "Société Générale",
                "BPCE",
                "Crédit Mutuel",
                "La Banque Postale",
                "HSBC France",
                "AXA Banque",
                "Banque Populaire",
                "Crédit Coopératif"
            ],
            "Japan": [
                "MUFG Bank",
                "Sumitomo Mitsui Banking Corporation",
                "Mizuho Bank",
                "Resona Bank",
                "SBI Sumishin Net Bank",
                "Japan Post Bank",
                "Juroku Bank",
                "Shinsei Bank",
                "Fukuoka Financial Group",
                "Chiba Bank"
            ],
            "China": [
                "Industrial and Commercial Bank of China",
                "China Construction Bank",
                "Agricultural Bank of China",
                "Bank of China",
                "Bank of Communications",
                "China Merchants Bank",
                "Postal Savings Bank of China",
                "Industrial Bank Co., Ltd.",
                "China Minsheng Bank",
                "Shanghai Pudong Development Bank"
            ],
            "Brazil": [
                "Banco do Brasil",
                "Itaú Unibanco",
                "Bradesco",
                "Santander Brasil",
                "Caixa Econômica Federal",
                "Banco Safra",
                "Banco Votorantim",
                "Banco Inter",
                "Banrisul",
                "Banco BMG"
            ],
            "Russia": [
                "Sberbank",
                "VTB Bank",
                "Gazprombank",
                "Rosselkhozbank",
                "Alfa-Bank",
                "Bank of Moscow",
                "Raiffeisenbank",
                "Promsvyazbank",
                "Ural Bank for Reconstruction and Development",
                "Tinkoff Bank"
            ],
            "South Africa": [
                "Standard Bank",
                "First National Bank",
                "Absa",
                "Nedbank",
                "Capitec Bank",
                "Investec",
                "Rand Merchant Bank",
                "African Bank",
                "Bank of Baroda",
                "Bidvest Bank"
            ],
            "Mexico": [
                "BBVA Mexico",
                "Citibanamex",
                "Santander México",
                "Banorte",
                "HSBC México",
                "Inbursa",
                "Banco Azteca",
                "Banregio",
                "Banjército",
                "Scotiabank Inverlat"
            ],
            "Italy": [
                "UniCredit",
                "Intesa Sanpaolo",
                "Cassa Depositi e Prestiti",
                "Banca Monte dei Paschi di Siena",
                "UBI Banca",
                "Banca Nazionale del Lavoro",
                "Credito Emiliano",
                "Banca Popolare",
                "Banca Popolare di Milano",
                "Banca Sella"
            ],
            "Spain": [
                "Banco Santander",
                "BBVA",
                "CaixaBank",
                "Bankia",
                "Banco Sabadell",
                "Banco de Galicia",
                "Unicaja Banco",
                "Banco Popular",
                "Kutxabank",
                "Ibercaja"
            ],
            "Netherlands": [
                "ING Bank",
                "Rabobank",
                "ABN AMRO",
                "SNS Bank",
                "ASN Bank",
                "Triodos Bank",
                "Van Lanschot",
                "Bunq",
                "RegioBank",
                "F. van Lanschot"
            ],
            "Switzerland": [
                "UBS",
                "Credit Suisse",
                "J. Safra Sarasin",
                "Raiffeisen Group",
                "Zürcher Kantonalbank",
                "Banque Cantonale Vaudoise",
                "Banque Cantonale Genève",
                "Pictet",
                "JPMorgan Chase",
                "Lombard Odier"
            ],
            "Sweden": [
                "Swedbank",
                "SEB",
                "Nordea",
                "Danske Bank",
                "Handelsbanken",
                "Svenska Handelsbanken",
                "Länsförsäkringar Bank",
                "Skandiabanken",
                "Ikano Bank",
                "Ålandsbanken"
            ],
            "Norway": [
                "DNB",
                "Nordea",
                "SpareBank 1",
                "Handelsbanken",
                "Danske Bank",
                "Sbanken",
                "Santander Consumer Bank",
                "Kredinor",
                "SpareBank 1 SR-Bank",
                "SpareBank 1 Østlandet"
            ],
            "Denmark": [
                "Danske Bank",
                "Nordea",
                "Jyske Bank",
                "Sydbank",
                "Nykredit",
                "Sparekassen Sjælland-Fyn",
                "Spar Nord Bank",
                "LandbrugsGruppen",
                "Lån & Spar Bank",
                "Ringkjøbing Landbobank"
            ],
            "Finland": [
                "Nordea",
                "OP Financial Group",
                "Danske Bank",
                "S-Pankki",
                "Handelsbanken",
                "Aktia",
                "Ålandsbanken",
                "POP Pankki",
                "Säästöpankki",
                "Muu Bank"
            ],
            "Austria": [
                "Erste Group Bank",
                "Raiffeisen Bank International",
                "UniCredit Bank Austria",
                "Oberbank",
                "Bawag P.S.K.",
                "Volksbank",
                "HYPO NOE",
                "SpareBank 1",
                "Kreissparkasse",
                "Sberbank"
            ],
            "Belgium": [
                "KBC Group",
                "Belfius",
                "ING Belgium",
                "Banque Degroof Petercam",
                "Crelan",
                "Keytrade Bank",
                "AXA Bank",
                "BNP Paribas Fortis",
                "Société Générale",
                "Fortis"
            ],
            "Poland": [
                "PKO Bank Polski",
                "Bank Pekao",
                "mBank",
                "ING Bank Śląski",
                "Santander Bank Polska",
                "Alior Bank",
                "Bank Millennium",
                "Credit Agricole",
                "Getin Bank",
                "BOŚ Bank"
            ],
            "Czech Republic": [
                "Česká spořitelna",
                "Komerční banka",
                "ČSOB",
                "UniCredit Bank",
                "Raiffeisenbank",
                "Sberbank",
                "Moneta Money Bank",
                "Expobank",
                "J&T Banka",
                "Air Bank"
            ],
            "Hungary": [
                "OTP Bank",
                "K&H Bank",
                "UniCredit Bank",
                "Raiffeisen Bank",
                "MKB Bank",
                "CIB Bank",
                "Erste Bank",
                "Takarékbank",
                "Budapest Bank",
                "Gránit Bank"
            ],
            "Portugal": [
                "Caixa Geral de Depósitos",
                "Banco Santander Totta",
                "Banco BPI",
                "Banco Popular",
                "Banco Português de Investimento",
                "Novo Banco",
                "Banco Finantia",
                "Millennium bcp",
                "Bank of Portugal",
                "Europass Bank"
            ],
            "Greece": [
                "National Bank of Greece",
                "Alpha Bank",
                "Eurobank",
                "Piraeus Bank",
                "Attica Bank",
                "Bank of Greece",
                "Emporiki Bank",
                "Geniki Bank",
                "Kredyt Bank",
                "Viva Bank"
            ],
            "Turkey": [
                "Ziraat Bankası",
                "İş Bankası",
                "Garanti BBVA",
                "Yapı Kredi",
                "Halkbank",
                "VakıfBank",
                "QNB Finansinvest",
                "Şekerbank",
                "Halk Bankası",
                "Turkish Bank"
            ],
            "Saudi Arabia": [
                "National Commercial Bank",
                "Al Rajhi Bank",
                "SABIC",
                "Saudi British Bank",
                "Saudi Investment Bank",
                "Arab National Bank",
                "Riyad Bank",
                "Alinma Bank",
                "Bank Al Jazira",
                "Al Baraka Banking Group"
            ],
            "United Arab Emirates": [
                "Emirates NBD",
                "Abu Dhabi Commercial Bank",
                "First Abu Dhabi Bank",
                "Dubai Islamic Bank",
                "HSBC Middle East",
                "Standard Chartered",
                "Mashreq Bank",
                "RAK Bank",
                "Union National Bank",
                "Commercial Bank International"
            ],
            "Qatar": [
                "Qatar National Bank",
                "Doha Bank",
                "Commercial Bank of Qatar",
                "Qatar Islamic Bank",
                "Barwa Bank",
                "Al Khaliji Bank",
                "International Bank of Qatar",
                "Masraf Al Rayan",
                "Qatar Development Bank",
                "Qatar Central Bank"
            ],
            "Kuwait": [
                "National Bank of Kuwait",
                "Kuwait Finance House",
                "Boubyan Bank",
                "Kuwait International Bank",
                "Commercial Bank of Kuwait",
                "Ahli United Bank",
                "Warba Bank",
                "Al Ahli Bank of Kuwait",
                "Al Baraka Bank",
                "Kuwait Investment Company"
            ],
            "Oman": [
                "Bank Muscat",
                "National Bank of Oman",
                "Bank Dhofar",
                "Oman Arab Bank",
                "Oman International Bank",
                "Al Izz Islamic Bank",
                "Bank Sohar",
                "Muscat Bank",
                "Sohar International Bank",
                "Al Baraka Bank"
            ],
            "Jordan": [
                "Arab Bank",
                "Jordan Kuwait Bank",
                "Bank of Jordan",
                "Jordan Commercial Bank",
                "Cairo Amman Bank",
                "Jordan Ahli Bank",
                "Al Baraka Bank",
                "Islamic International Arab Bank",
                "HSBC Jordan",
                "Arab Bank for Investment and Foreign Trade"
            ],
            "Lebanon": [
                "Bank of Beirut and the Arab Countries",
                "Fransabank",
                "Banque Libano-Française",
                "Lebanon & Gulf Bank",
                "Bank of Beirut",
                "Bank of Lebanon and the Levant",
                "Jammal Trust Bank",
                "Lebanon Bank",
                "Byblos Bank",
                "SGBL"
            ],
            "Egypt": [
                "National Bank of Egypt",
                "Banque Misr",
                "Qatar National Bank Al Ahli",
                "HSBC Egypt",
                "CIB",
                "AlexBank",
                "Egyptian Gulf Bank",
                "Arab African International Bank",
                "Faisal Islamic Bank",
                "United Bank of Egypt"
            ],
            "South Korea": [
                "Kookmin Bank",
                "Shinhan Bank",
                "Hana Bank",
                "Woori Bank",
                "KEB Hana Bank",
                "Industrial Bank of Korea",
                "NongHyup Bank",
                "Citibank Korea",
                "Standard Chartered Bank Korea",
                "Busan Bank"
            ],
            "Singapore": [
                "DBS Bank",
                "OCBC Bank",
                "United Overseas Bank",
                "HSBC Singapore",
                "Standard Chartered Singapore",
                "Citi Singapore",
                "RHB Bank",
                "Maybank Singapore",
                "Bank of China Singapore",
                "UOB Singapore"
            ],
            "Malaysia": [
                "Maybank",
                "CIMB Bank",
                "Public Bank",
                "Hong Leong Bank",
                "RHB Bank",
                "AmBank",
                "Affin Bank",
                "Bank Islam",
                "Bank Muamalat",
                "UOB Malaysia"
            ],
            "Thailand": [
                "Bangkok Bank",
                "Kasikornbank",
                "Siam Commercial Bank",
                "Krungthai Bank",
                "TMB Bank",
                "CIMB Thai",
                "Thanachart Bank",
                "Kiatnakin Bank",
                "UOB Thailand",
                "Standard Chartered Bank Thailand"
            ],
            "Vietnam": [
                "Vietcombank",
                "VietinBank",
                "BIDV",
                "Techcombank",
                "VPBank",
                "Military Bank",
                "ACB",
                "HDBank",
                "Sacombank",
                "Eximbank"
            ],
            "Philippines": [
                "BDO Unibank",
                "Metropolitan Bank & Trust Company",
                "Philippine National Bank",
                "Bank of the Philippine Islands",
                "Security Bank",
                "UnionBank",
                "China Bank",
                "Development Bank of the Philippines",
                "Land Bank of the Philippines",
                "RCBC"
            ],
            "Indonesia": [
                "Bank Mandiri",
                "Bank Rakyat Indonesia",
                "Bank Negara Indonesia",
                "Bank Central Asia",
                "Bank Danamon",
                "Bank CIMB Niaga",
                "Bank Permata",
                "Bank Bukopin",
                "Bank Tabungan Negara",
                "Bank Mega"
            ],
            "Pakistan": [
                "National Bank of Pakistan",
                "Habib Bank Limited",
                "United Bank Limited",
                "Standard Chartered Bank Pakistan",
                "MCB Bank",
                "Faysal Bank",
                "Al Baraka Bank Pakistan",
                "Bank Alfalah",
                "Dubai Islamic Bank Pakistan",
                "Pak Oman Investment Company"
            ],
            "Bangladesh": [
                "BRAC Bank",
                "Dutch-Bangla Bank",
                "Eastern Bank Limited",
                "Jamuna Bank",
                "National Bank Limited",
                "Prime Bank",
                "Southeast Bank",
                "Standard Chartered Bank Bangladesh",
                "City Bank",
                "UCBL"
            ],
            "Sri Lanka": [
                "Bank of Ceylon",
                "Commercial Bank of Ceylon",
                "Hatton National Bank",
                "National Development Bank",
                "Sampath Bank",
                "DFCC Bank",
                "People's Bank",
                "Union Bank",
                "Sri Lanka Insurance",
                "Lanka Orix Leasing Company"
            ],
            "Nepal": [
                "Nepal Investment Bank",
                "Nabil Bank",
                "Himalayan Bank",
                "Standard Chartered Bank Nepal",
                "Nepal Bank Limited",
                "Agricultural Development Bank",
                "Citizens Bank International",
                "Kumari Bank",
                "Prabhu Bank",
                "Janata Bank"
            ],
            "Myanmar": [
                "KBZ Bank",
                "AYA Bank",
                "CB Bank",
                "UAB Bank",
                "Myanmar Economic Bank",
                "Myanmar Investment and Commercial Bank",
                "First Private Bank",
                "Myanmar Oriental Bank",
                "Yoma Bank",
                "Shwe Bank"
            ],
            "Cambodia": [
                "ACLEDA Bank",
                "Canadia Bank",
                "Vattanac Bank",
                "Cambodia Asia Bank",
                "Foreign Trade Bank of Cambodia",
                "ANZ Royal Bank",
                "Maybank Cambodia",
                "Phnom Penh Commercial Bank",
                "Sathapana Bank",
                "Union Commercial Bank"
            ],
            "Laos": [
                "Banque Pour Le Commerce Exterieur Lao",
                "Lao Development Bank",
                "Lao-Viet Bank",
                "BCEL-KT",
                "Lao Bank",
                "Lao People's Bank",
                "Lao Export-Import Bank",
                "Lao Union Bank",
                "Lao National Bank",
                "Phongsavanh Bank"
            ],
            "Brunei": [
                "Bank Islam Brunei Darussalam",
                "Standard Chartered Brunei",
                "HSBC Brunei",
                "Bank of China Brunei",
                "Baiduri Bank",
                "Brunei Investment Agency",
                "Brunei Development Bank",
                "Brunei National Bank",
                "RHB Bank Brunei",
                "Maybank Brunei"
            ],
            "Maldives": [
                "Bank of Maldives",
                "Maldives Islamic Bank",
                "State Bank of India Maldives",
                "HSBC Maldives",
                "Standard Chartered Bank Maldives",
                "Bank of Ceylon Maldives",
                "National Bank of Maldives",
                "United Bank of Maldives",
                "Dhivehi Bank",
                "Faisal Islamic Bank Maldives"
            ],
            "New Zealand": [
                "ANZ Bank",
                "ASB Bank",
                "BNZ",
                "Westpac New Zealand",
                "Kiwibank",
                "Cooperative Bank",
                "TSB Bank",
                "SBS Bank",
                "Heartland Bank",
                "Mighty River Power"
            ],
            "Fiji": [
                "Bank of the South Pacific",
                "Westpac Fiji",
                "ANZ Fiji",
                "Fiji Development Bank",
                "Fiji National Bank",
                "Credit Corporation Fiji",
                "BSP Finance",
                "Fiji Islands Finance",
                "Cooperative Bank Fiji",
                "Fiji Development Bank"
            ],
            "Papua New Guinea": [
                "Bank of Papua New Guinea",
                "ANZ Papua New Guinea",
                "Westpac Papua New Guinea",
                "Bank of South Pacific",
                "Kina Bank",
                "National Bank of Papua New Guinea",
                "PNG Microfinance Ltd.",
                "Credit Corporation Papua New Guinea",
                "Bank of New Guinea",
                "Papua New Guinea Development Bank"
            ],
            "Solomon Islands": [
                "Bank South Pacific",
                "Westpac Solomon Islands",
                "ANZ Solomon Islands",
                "Solomon Islands National Bank",
                "Solomon Islands Development Bank",
                "Fiji Development Bank",
                "Credit Corporation Solomon Islands",
                "Solomon Islands Savings Bank",
                "Solomon Islands Bank",
                "National Bank Solomon Islands"
            ],
            "Vanuatu": [
                "Bank of Vanuatu",
                "Westpac Vanuatu",
                "ANZ Vanuatu",
                "Vanuatu Development Bank",
                "National Bank of Vanuatu",
                "Vanuatu Credit Corporation",
                "Vanuatu Savings Bank",
                "Vanuatu International Bank",
                "Vanuatu Finance Ltd.",
                "Vanuatu Commercial Bank"
            ],
            "Samoa": [
                "ANZ Samoa",
                "Westpac Samoa",
                "Samoa National Bank",
                "Samoa Development Bank",
                "Samoa Savings Bank",
                "Samoa Finance Ltd.",
                "Samoa International Bank",
                "Samoa Credit Corporation",
                "Samoa Investment Bank",
                "Samoa Bank Ltd."
            ],
            "Tonga": [
                "ANZ Tonga",
                "Westpac Tonga",
                "Tonga National Bank",
                "Tonga Development Bank",
                "Tonga Savings Bank",
                "Tonga Credit Corporation",
                "Tonga Finance Ltd.",
                "Tonga International Bank",
                "Tonga Bank Ltd.",
                "Tonga Commercial Bank"
            ],
            "Kiribati": [
                "ANZ Kiribati",
                "Westpac Kiribati",
                "Kiribati National Bank",
                "Kiribati Development Bank",
                "Kiribati Savings Bank",
                "Kiribati Credit Corporation",
                "Kiribati Finance Ltd.",
                "Kiribati International Bank",
                "Kiribati Bank Ltd.",
                "Kiribati Commercial Bank"
            ],
            "Marshall Islands": [
                "Bank of the Marshall Islands",
                "ANZ Marshall Islands",
                "Westpac Marshall Islands",
                "Marshall Islands Development Bank",
                "Marshall Islands Savings Bank",
                "Marshall Islands Credit Corporation",
                "Marshall Islands Finance Ltd.",
                "Marshall Islands International Bank",
                "Marshall Islands Bank Ltd.",
                "Marshall Islands Commercial Bank"
            ],
            "Tuvalu": [
                "ANZ Tuvalu",
                "Westpac Tuvalu",
                "Tuvalu National Bank",
                "Tuvalu Development Bank",
                "Tuvalu Savings Bank",
                "Tuvalu Credit Corporation",
                "Tuvalu Finance Ltd.",
                "Tuvalu International Bank",
                "Tuvalu Bank Ltd.",
                "Tuvalu Commercial Bank"
            ],
            "Nauru": [
                "ANZ Nauru",
                "Westpac Nauru",
                "Nauru National Bank",
                "Nauru Development Bank",
                "Nauru Savings Bank",
                "Nauru Credit Corporation",
                "Nauru Finance Ltd.",
                "Nauru International Bank",
                "Nauru Bank Ltd.",
                "Nauru Commercial Bank"
            ],
            "Palau": [
                "Palau National Bank",
                "ANZ Palau",
                "Westpac Palau",
                "Palau Development Bank",
                "Palau Savings Bank",
                "Palau Credit Corporation",
                "Palau Finance Ltd.",
                "Palau International Bank",
                "Palau Bank Ltd.",
                "Palau Commercial Bank"
            ],
            "Federated States of Micronesia": [
                "Federated States of Micronesia National Bank",
                "ANZ Micronesia",
                "Westpac Micronesia",
                "Micronesia Development Bank",
                "Micronesia Savings Bank",
                "Micronesia Credit Corporation",
                "Micronesia Finance Ltd.",
                "Micronesia International Bank",
                "Micronesia Bank Ltd.",
                "Micronesia Commercial Bank"
            ],
            "Guam": [
                "Bank of Guam",
                "ANZ Guam",
                "Westpac Guam",
                "Guam Development Bank",
                "Guam Savings Bank",
                "Guam Credit Corporation",
                "Guam Finance Ltd.",
                "Guam International Bank",
                "Guam Bank Ltd.",
                "Guam Commercial Bank"
            ],
            "Northern Mariana Islands": [
                "Northern Mariana Islands National Bank",
                "ANZ Northern Mariana Islands",
                "Westpac Northern Mariana Islands",
                "Northern Mariana Islands Development Bank",
                "Northern Mariana Islands Savings Bank",
                "Northern Mariana Islands Credit Corporation",
                "Northern Mariana Islands Finance Ltd.",
                "Northern Mariana Islands International Bank",
                "Northern Mariana Islands Bank Ltd.",
                "Northern Mariana Islands Commercial Bank"
            ],
            "American Samoa": [
                "American Samoa National Bank",
                "ANZ American Samoa",
                "Westpac American Samoa",
                "American Samoa Development Bank",
                "American Samoa Savings Bank",
                "American Samoa Credit Corporation",
                "American Samoa Finance Ltd.",
                "American Samoa International Bank",
                "American Samoa Bank Ltd.",
                "American Samoa Commercial Bank"
            ],
            "Anguilla": [
                "Bank of Anguilla",
                "ANZ Anguilla",
                "Westpac Anguilla",
                "Anguilla Development Bank",
                "Anguilla Savings Bank",
                "Anguilla Credit Corporation",
                "Anguilla Finance Ltd.",
                "Anguilla International Bank",
                "Anguilla Bank Ltd.",
                "Anguilla Commercial Bank"
            ],
            "Antigua and Barbuda": [
                "Bank of Antigua and Barbuda",
                "ANZ Antigua and Barbuda",
                "Westpac Antigua and Barbuda",
                "Antigua and Barbuda Development Bank",
                "Antigua and Barbuda Savings Bank",
                "Antigua and Barbuda Credit Corporation",
                "Antigua and Barbuda Finance Ltd.",
                "Antigua and Barbuda International Bank",
                "Antigua and Barbuda Bank Ltd.",
                "Antigua and Barbuda Commercial Bank"
            ],
            "Barbados": [
                "Barbados National Bank",
                "ANZ Barbados",
                "Westpac Barbados",
                "Barbados Development Bank",
                "Barbados Savings Bank",
                "Barbados Credit Corporation",
                "Barbados Finance Ltd.",
                "Barbados International Bank",
                "Barbados Bank Ltd.",
                "Barbados Commercial Bank"
            ],
            "Belize": [
                "Belize Bank",
                "ANZ Belize",
                "Westpac Belize",
                "Belize Development Bank",
                "Belize Savings Bank",
                "Belize Credit Corporation",
                "Belize Finance Ltd.",
                "Belize International Bank",
                "Belize Bank Ltd.",
                "Belize Commercial Bank"
            ],
            "Bermuda": [
                "Bermuda National Bank",
                "ANZ Bermuda",
                "Westpac Bermuda",
                "Bermuda Development Bank",
                "Bermuda Savings Bank",
                "Bermuda Credit Corporation",
                "Bermuda Finance Ltd.",
                "Bermuda International Bank",
                "Bermuda Bank Ltd.",
                "Bermuda Commercial Bank"
            ],
            "British Virgin Islands": [
                "British Virgin Islands National Bank",
                "ANZ British Virgin Islands",
                "Westpac British Virgin Islands",
                "British Virgin Islands Development Bank",
                "British Virgin Islands Savings Bank",
                "British Virgin Islands Credit Corporation",
                "British Virgin Islands Finance Ltd.",
                "British Virgin Islands International Bank",
                "British Virgin Islands Bank Ltd.",
                "British Virgin Islands Commercial Bank"
            ],
            "Cayman Islands": [
                "Cayman Islands National Bank",
                "ANZ Cayman Islands",
                "Westpac Cayman Islands",
                "Cayman Islands Development Bank",
                "Cayman Islands Savings Bank",
                "Cayman Islands Credit Corporation",
                "Cayman Islands Finance Ltd.",
                "Cayman Islands International Bank",
                "Cayman Islands Bank Ltd.",
                "Cayman Islands Commercial Bank"
            ],
            "Montserrat": [
                "Montserrat National Bank",
                "ANZ Montserrat",
                "Westpac Montserrat",
                "Montserrat Development Bank",
                "Montserrat Savings Bank",
                "Montserrat Credit Corporation",
                "Montserrat Finance Ltd.",
                "Montserrat International Bank",
                "Montserrat Bank Ltd.",
                "Montserrat Commercial Bank"
            ],
            "Turks and Caicos Islands": [
                "Turks and Caicos Islands National Bank",
                "ANZ Turks and Caicos Islands",
                "Westpac Turks and Caicos Islands",
                "Turks and Caicos Islands Development Bank",
                "Turks and Caicos Islands Savings Bank",
                "Turks and Caicos Islands Credit Corporation",
                "Turks and Caicos Islands Finance Ltd.",
                "Turks and Caicos Islands International Bank",
                "Turks and Caicos Islands Bank Ltd.",
                "Turks and Caicos Islands Commercial Bank"
            ],
            "Saint Kitts and Nevis": [
                "Saint Kitts and Nevis National Bank",
                "ANZ Saint Kitts and Nevis",
                "Westpac Saint Kitts and Nevis",
                "Saint Kitts and Nevis Development Bank",
                "Saint Kitts and Nevis Savings Bank",
                "Saint Kitts and Nevis Credit Corporation",
                "Saint Kitts and Nevis Finance Ltd.",
                "Saint Kitts and Nevis International Bank",
                "Saint Kitts and Nevis Bank Ltd.",
                "Saint Kitts and Nevis Commercial Bank"
            ],
            "Saint Lucia": [
                "Saint Lucia National Bank",
                "ANZ Saint Lucia",
                "Westpac Saint Lucia",
                "Saint Lucia Development Bank",
                "Saint Lucia Savings Bank",
                "Saint Lucia Credit Corporation",
                "Saint Lucia Finance Ltd.",
                "Saint Lucia International Bank",
                "Saint Lucia Bank Ltd.",
                "Saint Lucia Commercial Bank"
            ],
            "Saint Vincent and the Grenadines": [
                "Saint Vincent and the Grenadines National Bank",
                "ANZ Saint Vincent and the Grenadines",
                "Westpac Saint Vincent and the Grenadines",
                "Saint Vincent and the Grenadines Development Bank",
                "Saint Vincent and the Grenadines Savings Bank",
                "Saint Vincent and the Grenadines Credit Corporation",
                "Saint Vincent and the Grenadines Finance Ltd.",
                "Saint Vincent and the Grenadines International Bank",
                "Saint Vincent and the Grenadines Bank Ltd.",
                "Saint Vincent and the Grenadines Commercial Bank"
            ]
        }


        // Populate country dropdown
        function populateCountries() {
            var selectCountry = document.getElementById("country");
            for (var country in bankNamesByCountry) {
                var option = document.createElement("option");
                option.value = country;
                option.text = country;
                selectCountry.appendChild(option);
            }
        }

        // Populate bank names based on selected country
        function populateBankNames() {
            var selectCountry = document.getElementById("country");
            var selectedCountry = selectCountry.value;
            var selectBank = document.getElementById("bn");
            selectBank.innerHTML = "<option value=''>Select a bank</option>"; // Reset bank names dropdown

            if (selectedCountry in bankNamesByCountry) {
                var bankNames = bankNamesByCountry[selectedCountry];
                for (var i = 0; i < bankNames.length; i++) {
                    var option = document.createElement("option");
                    option.value = bankNames[i];
                    option.text = bankNames[i];
                    selectBank.appendChild(option);
                }
            }
        }

        // Form validation
        function Validate_Data(f) {
            var accountNumberPattern = /^[0-9]{9,18}$/; // Assuming account numbers are between 9 and 18 digits
            var ifscPattern = /^[A-Z]{4}0[A-Z0-9]{6}$/; // Standard IFSC format
            var pinPattern = /^[0-9]{4,6}$/; // Assuming PIN is between 4 and 6 digits

            var bn = document.getElementById("bn").value;
            var ac = document.getElementById("ac").value;
            var ifc = document.getElementById("ifc").value;
            var pin = document.getElementById("pin").value;

            if (bn == "") {
                alert('Bank Name cannot be empty');
                return false;
            }

            if (ac == "") {
                alert('Account Number cannot be empty');
                return false;
            }
            if (!accountNumberPattern.test(ac)) {
                alert('Account Number must be between 9 and 18 digits');
                return false;
            }

            if (ifc == "") {
                alert('IFSC Code cannot be empty');
                return false;
            }
            if (!ifscPattern.test(ifc)) {
                alert('IFSC Code must be in the format of 4 letters, a 0, and 6 alphanumeric characters');
                return false;
            }

            if (pin == "") {
                alert('PIN cannot be empty');
                return false;
            }
            if (!pinPattern.test(pin)) {
                alert('PIN must be between 4 and 6 digits');
                return false;
            }

            return true;
        }

        window.onload = function() {
            populateCountries();
            document.getElementById("country").addEventListener("change", populateBankNames);
        };
    </script>

   
    <!-- Footer End -->
 <%
                                    }
                                    else
                                    {
                                        session.setAttribute("msg", "Session Out Please Login");
                                        response.sendRedirect("farmer_home.jsp");
                                    }
                                        %>
                                      

    <!-- Back to Top -->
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