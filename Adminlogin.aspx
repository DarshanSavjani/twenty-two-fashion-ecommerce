<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Adminlogin.aspx.cs" Inherits="_22Store.Admin.Adminlogin" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
   
         <meta charset="utf-8"/>
    <meta http-equiv="X-UA-Compatible" content="IE=edge"/>
    <!-- Tell the browser to be responsive to screen width -->
    <meta name="viewport" content="width=device-width, initial-scale=1"/>
    <meta name="description" content=""/>
    <meta name="author" content=""/>
    <!-- Favicon icon -->
    <link rel="icon" type="image/png" sizes="16x16" href="../User Template/img/22stroe.jpg"/>
    <title>22Store</title>
    <!-- Custom CSS -->
    <link href="../Admin Template/assets/extra-libs/c3/c3.min.css" rel="stylesheet"/>
    <link href="../Admin Template/assets/libs/chartist/dist/chartist.min.css" rel="stylesheet"/>
    <link href="../Admin Template/assets/extra-libs/jvector/jquery-jvectormap-2.0.2.css" rel="stylesheet" />
    <!-- Custom CSS -->
    <link href="../Admin Template/dist/css/style.min.css" rel="stylesheet"/>
    <!-- HTML5 Shim and Respond.js IE8 support of HTML5 elements and media queries -->
    <!-- WARNING: Respond.js doesn't work if you view the page via file:// -->
    <!--[if lt IE 9]>
    <script src="https://oss.maxcdn.com/libs/html5shiv/3.7.0/html5shiv.js"></script>
    <script src="https://oss.maxcdn.com/libs/respond.js/1.4.2/respond.min.js"></script>
<![endif]-->

   
 
</head>
<body>
    <form id="form1" runat="server">
        <div>
             <div class="main-wrapper">
        <!-- ============================================================== -->
        <!-- Preloader - style you can find in spinners.css -->
        <!-- ============================================================== -->
        <div class="preloader">
            <div class="lds-ripple">
                <div class="lds-pos"></div>
                <div class="lds-pos"></div>
            </div>
        </div>
        <!-- ============================================================== -->
        <!-- Preloader - style you can find in spinners.css -->
        <!-- ============================================================== -->
        <!-- ============================================================== -->
        <!-- Login box.scss -->
        <!-- ============================================================== -->
        <div class="auth-wrapper d-flex no-block justify-content-center align-items-center position-relative"
            style="background:url(../img/auth-bg.jpg) no-repeat center center;">
            <div class="auth-box row">
                <div class="col-lg-7 col-md-5 modal-bg-img" style="background-image: url(../img/loginillustration.jpg);">
                </div>
                <div class="col-lg-5 col-md-7 bg-white">
                    <div class="p-3">
                        <div class="text-center">
                            
                        </div>
                        <h2 class="mt-3 text-center">Sign In</h2>
                        <p class="text-center">Enter your User Name and password to access admin panel.</p>
                        <form class="mt-4">
                            <div class="row">
                                <div class="col-lg-12">
                                    <div class="form-group">
                                        <label class="text-dark" for="uname">Username</label>
                                        <asp:TextBox ID="username" class="form-control" placeholder="enter your username" runat="server"></asp:TextBox>
                                       <!-- <input class="form-control" id="uname" type="text"
                                            placeholder="enter your username" />-->
                                    </div>
                                </div>
                                <div class="col-lg-12">
                                    <div class="form-group">
                                        <label class="text-dark" for="pwd">Password</label>
                                        <asp:TextBox ID="password" class="form-control"  type="password" placeholder="enter your password" runat="server"></asp:TextBox>

                                       
                                       <!-- <input class="form-control" id="pwd" type="password"
                                            placeholder="enter your password"/>-->
                                    </div>
                                </div>
                                <div class="col-lg-12 text-center">
                                    <asp:Button ID="Button1" class="btn btn-block btn-dark" runat="server" Text="Sign In" OnClick="Button1_Click" />
                                   <!-- <button type="submit" class="btn btn-block btn-dark">Sign In</button>-->
                                </div>

                                  <div class="col-lg-12 text-center">
                                 <asp:Label ID="error"  class="text-danger" runat="server" Text="" Visible="false"></asp:Label>
                                </div>
                                <div class="col-lg-12 text-center mt-5">

                                    Don't have an account? <a href="#" class="text-danger">Sign Up</a>
                                </div>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
        <!-- ============================================================== -->
        <!-- Login box.scss -->
        <!-- ============================================================== -->
    </div>
    <!-- ============================================================== -->
    <!-- All Required js -->
    <!-- ============================================================== -->
    <script src="assets/libs/jquery/dist/jquery.min.js "></script>
    <!-- Bootstrap tether Core JavaScript -->
    <script src="assets/libs/popper.js/dist/umd/popper.min.js "></script>
    <script src="assets/libs/bootstrap/dist/js/bootstrap.min.js "></script>
    <!-- ============================================================== -->
    <!-- This page plugin js -->
    <!-- ============================================================== -->
    <script>
        $(".preloader ").fadeOut();
    </script>
        </div>
    </form>

     <!-- All Jquery -->
<!-- ============================================================== -->
<script src="../Admin Template/assets/libs/jquery/dist/jquery.min.js"></script>
<script src="../Admin Template/assets/libs/popper.js/dist/umd/popper.min.js"></script>
<script src="../Admin Template/assets/libs/bootstrap/dist/js/bootstrap.min.js"></script>
<!-- apps -->
<!-- apps -->
<script src="../Admin Template/dist/js/app-style-switcher.js"></script>
<script src="../Admin Template/dist/js/feather.min.js"></script>
<script src="../Admin Template/assets/libs/perfect-scrollbar/dist/perfect-scrollbar.jquery.min.js"></script>
<script src="../Admin Template/dist/js/sidebarmenu.js"></script>
<!--Custom JavaScript -->
<script src="../Admin Template/dist/js/custom.min.js"></script>
<!--This page JavaScript -->
<script src="../Admin Template/assets/extra-libs/c3/d3.min.js"></script>
<script src="../Admin Template/assets/extra-libs/c3/c3.min.js"></script>
<script src="../Admin Template/assets/libs/chartist/dist/chartist.min.js"></script>
<script src="../Admin Template/assets/libs/chartist-plugin-tooltips/dist/chartist-plugin-tooltip.min.js"></script>
<script src="../Admin Template/assets/extra-libs/jvector/jquery-jvectormap-2.0.2.min.js"></script>
<script src="../Admin Template/assets/extra-libs/jvector/jquery-jvectormap-world-mill-en.js"></script>
<script src="../Admin Template/dist/js/pages/dashboards/dashboard1.min.js"></script>
   
</body>
</html>
