<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import = "java.io.*" %>
<%@ page import = "java.io.*, java.util.*"%>
<!DOCTYPE html>
<html lang="zxx">
<head>
    <title>Admin</title>
    <!-- Meta tag Keywords -->
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta charset="UTF-8" />
    <meta name="keywords" content="Medizin Responsive web template, Bootstrap Web Templates, Flat Web Templates, Android Compatible web template, Smartphone Compatible web template, free webdesigns for Nokia, Samsung, LG, SonyEricsson, Motorola web design" />
    <script>
        addEventListener("load", function() {
            setTimeout(hideURLbar, 0);
        }, false);

        function hideURLbar() {
            window.scrollTo(0, 1);
        }

    </script>
    <!-- //Meta tag Keywords -->
    <!-- Custom-Files -->
    <link rel="stylesheet" href="css7/bootstrap.css">
    <!-- Bootstrap-Core-CSS -->
    <link rel="stylesheet" href="css7/style.css" type="text/css" media="all" />
    <link rel="stylesheet" href="css7/slider.css" type="text/css" media="all" />
    <!-- Style-CSS -->
    <!-- font-awesome-icons -->
    <link href="css7/font-awesome.css" rel="stylesheet">
    <!-- //font-awesome-icons -->
    <!-- /Fonts -->
    <link href="//fonts.googleapis.com/css?family=Poppins:100,100i,200,200i,300,300i,400,400i,500,500i,600,600i,700,700i,800,800i,900" rel="stylesheet">
    <!-- //Fonts -->
</head>

<body>
    <!-- mian-content -->
    <div class="main-w3layouts-header-sec" id="home">
        <!-- header -->
        <header>
            <div class="container">
                <div class="header d-lg-flex justify-content-between align-items-center">
                    <div class="header-section">
                        <h1>
                            <a class="navbar-brand logo editContent" href="#">
                                ADMIN
                            </a>
                        </h1>
                    </div>
                    <div class="nav_section">
                        <nav>
                            <label for="drop" class="toggle mt-lg-0 mt-1"><span class="fa fa-bars" aria-hidden="true"></span></label>
                            <input type="checkbox" id="drop" />
                            <ul class="menu">
                                <li><a href="index.jsp">Home</a></li>
                                <li>
                                    <label for="drop-2" class="toggle">Dropdown <span class="fa fa-angle-down" aria-hidden="true"></span> </label>
                                    <a href="#">REGISTER <span class="fa fa-angle-down" aria-hidden="true"></span></a>
                                    <input type="checkbox" id="drop-2" />
                                    <ul class="inner-dropdown">
                                        <li><a href="ad_viewcnreg.jsp">CENTRIFUGATION</a></li>
                                        <li><a href="ad_viewanreg.jsp">ANTIOXIDANT</a></li>
                                        <li><a href="ad_viewsusreg.jsp">SUSTAINABILITY</a></li>
                                        <li><a href="ad_viewanqareg.jsp">ANTIOXIDANT QA</a></li>
                                    </ul>
                                </li>
                                <li><a href="ad_upload.jsp">UPLOAD</a></li>
                                <li>
                                    <label for="drop-2" class="toggle">Dropdown <span class="fa fa-angle-down" aria-hidden="true"></span> </label>
                                    <a href="#">APPROVE REPORT<span class="fa fa-angle-down" aria-hidden="true"></span></a>
                                    <input type="checkbox" id="drop-2" />
                                    <ul class="inner-dropdown">
                                        <li><a href="ad_viewcn.jsp">CN REPORT</a></li>
                                        <li><a href="ad_viewan.jsp">AN REPORT</a></li>
                                        <li><a href="ad_viewsus.jsp">SUS REPORT</a></li>
                                        <li><a href="ad_viewanqa.jsp">ANQA REPORT</a></li>
                                    </ul>
                                </li>
                                <li><a href="index.jsp">LOGOUT</a></li>
                            </ul>
                        </nav>
                    </div>

                </div>
            </div>
        </header>
        <!-- //header -->
        <!-- banner -->
        <section class="banner_w3pvt">
            <div class="csslider infinity" id="slider1">
                <input type="radio" name="slides" checked="checked" id="slides_1" />
                <input type="radio" name="slides" id="slides_2" />
                <input type="radio" name="slides" id="slides_3" />

                <ul>
                    <li>
                        <div class="banner-top">
                            <div class="overlay">
                                <div class="container">
                                    <div class="banner-info">
                                        <div class="banner-w3layouts-inner text-center">
                                            <h4>Total phenols content and antioxidant activity</h4>
                                          <!--   <h3>Strategy</h3> -->
                                           <!--  <ul class="banner-w3layouts-top-icons text-center">
                                                <li class="icons mx-auto">Connect With Us :
                                                </li>
                                                <li class="icons mx-auto">
                                                    <a href="#" class="face-bk"><span class="fa fa-facebook" aria-hidden="true"></span></a></li>

                                                <li class="icons mx-auto"><a href="#" class="twitter"><span class="fa fa-twitter" aria-hidden="true"></span></a></li>
                                                <li class="icons mx-auto"><a href="#" class="dribble"><span class="fa fa-dribbble"></span></a></li>

                                            </ul> -->
                                        </div>

                                    </div>
                                </div>
                            </div>
                        </div>
                    </li>
                    <li>
                        <div class="banner-top1">
                            <div class="overlay">
                                <div class="container">
                                    <div class="banner-info">
                                        <div class="banner-w3layouts-inner text-center">
                                            <h4>Welcome to My Website</h4>
                                            <h3>Guidance</h3>
                                            <ul class="banner-w3layouts-top-icons text-center">
                                                <li class="icons mx-auto">Connect With Us :
                                                </li>
                                                <li class="icons mx-auto">
                                                    <a href="#" class="face-bk"><span class="fa fa-facebook" aria-hidden="true"></span></a></li>

                                                <li class="icons mx-auto"><a href="#" class="twitter"><span class="fa fa-twitter" aria-hidden="true"></span></a></li>
                                                <li class="icons mx-auto"><a href="#" class="dribble"><span class="fa fa-dribbble"></span></a></li>

                                            </ul>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </li>
                    <li>
                        <div class="banner-top2">
                            <div class="overlay">
                                <div class="container">
                                    <div class="banner-info">
                                        <div class="banner-w3layouts-inner text-center">
                                            <h4>Welcome to My Website</h4>
                                            <h3>Progress</h3>

                                            <ul class="banner-w3layouts-top-icons text-center">
                                                <li class="icons mx-auto">Connect With Us :
                                                </li>
                                                <li class="icons mx-auto">
                                                    <a href="#" class="face-bk"><span class="fa fa-facebook" aria-hidden="true"></span></a></li>

                                                <li class="icons mx-auto"><a href="#" class="twitter"><span class="fa fa-twitter" aria-hidden="true"></span></a></li>
                                                <li class="icons mx-auto"><a href="#" class="dribble"><span class="fa fa-dribbble"></span></a></li>

                                            </ul>
                                        </div>

                                    </div>
                                </div>
                            </div>
                        </div>
                    </li>

                </ul>
               <!--  <div class="arrows">
                    <label for="slides_1"></label>
                    <label for="slides_2"></label>
                    <label for="slides_3"></label>

                </div> -->
            </div>
        </section>
        <!-- //slider -->
    </div>

    <!-- //banner -->
    <!-- //banner-botttom -->
    <section class="content-info py-5" id="about">
        <div class="container py-md-5">
            <div class="text-center px-lg-5">
                <div class="title-desc text-center px-lg-5">
                    <p class="px-lg-5 sub-wthree">levels of the independent variables along with the extraction time were selected based on results from preliminary experimentation</p>
                    <a class="btn mt-lg-4 mt-3 read" href="single.html" role="button"><span class="fa fa-play" aria-hidden="true"></span></a>
                </div>
            </div>
        </div>
    </section>
    <!-- //banner-botttom -->
    <!-- /about -->
    <section class="about py-md-5 py-5" id="about">
        <div class="container py-md-5">
            <div class="feature-grids row mt-3">
                <div class="col-lg-4 gd-bottom mt-4">
                    <div class="bottom-gd p-lg-5 p-4">
                        <span class="fa fa-pencil-square-o" aria-hidden="true"></span>
                        <h3 class="my-3">Extraction of Polyphenolic</h3>
                        <p>The final solution was centrifuged at 4500 rpm for 5 min after vigorous agitation.</p>
                    </div>
                </div>
                <div class="col-lg-4 gd-bottom mt-4">
                    <div class="bottom-gd2-active p-lg-5 p-4">
                        <span class="fa fa-podcast" aria-hidden="true"></span>
                        <h3 class="my-3">Radical Activity</h3>
                        <p>The capacity to scavenge the DPPH radical was expressed, and the IC50 was calculated activities</p>
                    </div>
                </div>
                <div class="col-lg-4 gd-bottom mt-4">
                    <div class="bottom-gd p-lg-5 p-4">
                        <span class="fa fa-flask" aria-hidden="true"></span>
                        <h3 class="my-3">Statistical Analysis</h3>
                        <p>To determine whether there were any statistically significant differences between the mean values.</p>
                    </div>
                </div>

            </div>

        </div>
    </section>
    <!-- //about -->
    <!--/banner-bottom -->
    <!-- <section class="collections-gid-w3layouts" id="skills">
        <div class="container-fluid">
            <div class="row">
                <div class="col-lg-6 progress-content-img px-lg-0">
                    <img src="images/img1.jpg" alt="" class="img-fluid image1">
                </div>
                <div class="col-lg-6 progress-content text-left p-lg-5 my-lg-5">
                    <div class="py-lg-3 px-lg-5 p-md-5 p-3">
                        <h3 class="title-w3pvt mb-5">Our Skills</h3>
                        <p>Praesent ullamcorper dui turpis.At vero eos et accusam et justo duo dolores et ea rebum.Integer sit amet mattis quam, sit amet ultricies velit. Praesent ullamcorper dui turpis.
                            Praesent ullamcorper dui turpis.At vero eos et accusam et justo duo dolores et ea rebum.At vero eos et accusam .</p>
                        <div class="progress-w3pvt mt-5">
                            <div class="progress-one">
                                <h4 class="progress-wthree">Simple Websites</h4>
                                <div class="progress">
                                    <div class="progress-bar progress-bar-striped" role="progressbar" style="width: 40%" aria-valuenow="40" aria-valuemin="0" aria-valuemax="100"></div>
                                </div>
                            </div>
                            <div class="progress-one my-lg-4">
                                <h4 class="progress-wthree">Strategy</h4>
                                <div class="progress">
                                    <div class="progress-bar progress-bar-striped" role="progressbar" style="width: 55%" aria-valuenow="55" aria-valuemin="0" aria-valuemax="100"></div>
                                </div>
                            </div>
                            <div class="progress-one">
                                <h4 class="progress-wthree">Online Marketing</h4>
                                <div class="progress">
                                    <div class="progress-bar progress-bar-striped" role="progressbar" style="width: 50%" aria-valuenow="50" aria-valuemin="0" aria-valuemax="100"></div>
                                </div>
                            </div>
                            <div class="progress-one my-lg-4">
                                <h4 class="progress-wthree">Social Media</h4>
                                <div class="progress">
                                    <div class="progress-bar progress-bar-striped" role="progressbar" style="width: 70%" aria-valuenow="70" aria-valuemin="0" aria-valuemax="100"></div>
                                </div>
                            </div>
                            <div class="progress-one">
                                <h4 class="progress-wthree">24/7 support</h4>
                                <div class="progress">
                                    <div class="progress-bar progress-bar-striped" role="progressbar" style="width: 90%" aria-valuenow="90" aria-valuemin="0" aria-valuemax="100"></div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section> -->
    <!-- /full-grid -->
    <!--/banner-bottom -->
    <!-- <section class="collections-gid-w3layouts">
        <div class="container-fluid">
            <div class="row">

                <div class="col-lg-6 progress-content text-left p-lg-5 my-lg-5">
                    <div class="py-lg-3 px-lg-5 p-md-5 p-3">
                        <h3 class="title-w3pvt mb-5">Our Vision</h3>

                        <p>Praesent ullamcorper dui turpis.At vero eos et accusam et justo duo dolores et ea rebum.Integer sit amet mattis quam, sit amet ultricies velit. Praesent ullamcorper dui turpis.
                            Praesent ullamcorper dui turpis.At vero eos et accusam et justo duo dolores et ea rebum.At vero eos et accusam .</p>
                        <ul class="tic-info list-unstyled mt-5">
                            <li>

                                <span class="fa fa-check mr-2"></span> Integer sit amet mattis quam

                            </li>
                            <li>

                                <span class="fa fa-check mr-2"></span> Praesent ullamcorper dui turpis

                            </li>
                            <li>

                                <span class="fa fa-check mr-2"></span> Integer sit amet mattis quam

                            </li>
                            <li>
                                <span class="fa fa-check mr-2"></span> Integer sit amet mattis quam

                            </li>
                            <li>

                                <span class="fa fa-check mr-2"></span> Integer sit amet mattis quam

                            </li>
                            <li>

                                <span class="fa fa-check mr-2"></span> Praesent ullamcorper dui turpis

                            </li>
                        </ul>
                    </div>

                </div>
                <div class="col-lg-6 progress-content-img two px-lg-0">
                    <img src="images/img2.jpg" alt="" class="img-fluid image1">
                </div>
            </div>
        </div>
    </section> -->
    <!-- /banner-bottom -->
    <!-- /features -->
    <section class="about py-md-5 py-5" id="services">
        <div class="container py-md-5">
            <h3 class="title-w3pvt text-center mb-5">Olive Production</h3>
            <div class="feature-grids row mt-5">
                <div class="col-lg-4 gd-bottom process-1 text-lg-right text-center  p-lg-5">

                    <h3 class="my-3">Olive Leaves</h3>
                    <p>Where the Olive Tree Pruning Biomass (OTPB) branches that do not exceed a centimeter in thickness</p>
                </div>
                <div class="col-lg-4 gd-bottom text-center">
                    <img src="images/process.png" alt="" class="img-fluid image1">
                </div>
                <div class="col-lg-4 gd-bottom process-1 text-lg-left text-center  p-lg-5">


                    <h3 class="my-3">Olive Leaf Extracts</h3>
                    <p>The polyphenolic profile is also affected by agronomic factors such as the leaf age, geographical origin.</p>

                </div>

            </div>
            <div class="feature-grids row mt-3">
                <div class="col-lg-4 gd-bottom">


                </div>
                <div class="col-lg-4 gd-bottom text-center p-lg-5">


                    <h3 class="my-3">Anti-atherosclerotic Effect</h3>
                    <p>These have shown a capacity to dilate coronary blood vessels and consequently reduce the incidence of heart disease.</p>

                </div>
                <div class="col-lg-4">

                </div>

            </div>

        </div>
    </section>
   </body>

</html>
