<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="UserRegister.aspx.cs" Inherits="_22Store.User.UserRegister" %>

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
            <div class="auth-box row text-center">
                <div class="col-lg-7 col-md-5 modal-bg-img" style="background-image: url(../img/registerillustration.jpg);">
                </div>
                <div class="col-lg-5 col-md-7 bg-white">
                    <div class="p-3"> 
                        <h2 class="mt-3 text-center">Sing Up</h2>

                       <p class="text-center">Now Create Account</p>
                        <form class="mt-4">
                            <div class="row">
                                 <div class="col-lg-12">
                                     <div class="form-group">
                                          <asp:TextBox ID="Firstname" class="form-control" type="text" placeholder="First Name" runat="server" required="required"></asp:TextBox>
                                        
                                       <!-- <input class="form-control" type="text" placeholder="First Name"/>-->
                                     </div>
                                     </div>
                                <div class="col-lg-12">
                                    <div class="form-group">
                                         <asp:TextBox ID="Lastname" class="form-control" type="text" placeholder="Last Name" runat="server" required="required"></asp:TextBox>
                                      <!--  <input class="form-control" type="text" placeholder="Last Name"/>-->
                                    </div>
                                </div>
                                <div class="col-lg-12">
                                    <div class="form-group">
                                         <asp:TextBox ID="Email" class="form-control" type="text" placeholder="Email Address" runat="server" required="required"></asp:TextBox>
                                       <!-- <input class="form-control" type="email" placeholder="email address"/>-->
                                    </div>
                                    
                                </div>

                                 <div class="col-lg-12">
                                <div class="form-group">
                                     <asp:TextBox ID="Phone" class="form-control" type="text" placeholder="Phone Number" runat="server" required="required"></asp:TextBox>

                                       <!-- <input class="form-control" type="text" placeholder="Phone Number"/>-->
                                </div>
                                </div>
                                <div class="col-lg-12">
                                    <div class="form-group">
                                        <asp:TextBox ID="Password" class="form-control"  placeholder="password" runat="server" TextMode="Password" required="required"></asp:TextBox>

                                        <!--<input class="form-control" type="password" placeholder="password">-->
                                    </div>
                                </div>
                                <div class="col-lg-12">
                                         <div class="form-group">
                                             <asp:TextBox class="form-control" type="password" placeholder=" Confirm password" ID="Confirm" runat="server" ></asp:TextBox>
                                             <asp:CustomValidator ID="CustomValidator1" runat="server" ErrorMessage="Do Not Match" ControlToValidate="Password"></asp:CustomValidator>
                                       <!-- <input class="form-control" type="password" placeholder=" Confirm password">-->
                                  </div>
                                </div>
                                <div class="col-lg-12 text-center">
                                   
                                    <asp:Button ID="singup" class="btn btn-block btn-dark" runat="server" Text="Sign Up" OnClick="singup_Click" />
                                   <!-- <button type="submit" class="btn btn-block btn-dark">Sign Up</button>-->
                                </div>
                                 
                                <div class="col-lg-12 text-center mt-5">
                                    Already have an account? <a href="userlogin.aspx" class="text-danger">Sign In</a>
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
