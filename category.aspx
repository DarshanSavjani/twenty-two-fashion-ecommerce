<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/adminhome.Master" AutoEventWireup="true" CodeBehind="category.aspx.cs" Inherits="_22Store.Admin.Contact" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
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
                <div class="col-lg-7 col-md-5 modal-bg-img" style="background-image: url(../img/categorybg.jpg);">
                </div>
                <div class="col-lg-5 col-md-7 bg-white">
                    <div class="p-3">
                        <div class="text-center">
                            
                        </div>
                        <h2 class="mt-3 text-center">Add Category</h2>
                        <p class="text-center">Add you category for you find esay product</p>
                        <form class="mt-4">
                            <div class="row">
                                <div class="col-lg-12">
                                    <div class="form-group">
                                        <label class="text-dark" for="category">Category name</label>
                                        <asp:TextBox ID="category" class="form-control" placeholder="enter your category name" runat="server"></asp:TextBox>
                                       <!-- <input class="form-control" id="uname" type="text"
                                            placeholder="enter your username" />-->
                                    </div>
                                </div>
                                 <div class="col-lg-12 text-center">
                                       <asp:Button ID="Button2" class="btn btn-block btn-info" runat="server" Text="Add "  OnClick="btnadd_Click" />
                                                <!-- <button type="submit" class="btn btn-block btn-dark">Sign In</button>-->
                                        </div>

                                <div class="col-lg-12">
                                    <div class="form-group">
                                        <label class="text-dark" for="pwd">Select name</label>
                                        <asp:DropDownList ID="categorylist" class="form-control" runat="server"></asp:DropDownList>
                                        
                                       <!-- <asp:TextBox ID="select" class="form-control"  type="password" placeholder="enter your password" runat="server"></asp:TextBox>-->

                                       
                                       <!-- <input class="form-control" id="pwd" type="password"
                                            placeholder="enter your password"/>-->
                                    </div>
                                </div>
                                <div class="col-lg-12 text-center">
                                    <asp:Button ID="Button1" class="btn btn-block btn-danger" runat="server" Text="Remove" OnClick="btnremove_Click" />
                                   <!-- <button type="submit" class="btn btn-block btn-dark">Sign In</button>-->
                                </div>

                                  <div class="col-lg-12 text-center">
                                 <asp:Label ID="error"  class="text-danger" runat="server" Text="" Visible="false"></asp:Label>
                                </div>
                                  <div class="col-lg-12 text-center">
                                     <asp:Label ID="error1"  class="text-danger" runat="server" Text="" Visible="false"></asp:Label>
                                            </div>
                                <div class="col-lg-12 text-center mt-5">

                                    Check list your category? <a  class="text-danger">Is add</a>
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
    <script src="../Admin Template/assets/libs/jquery/dist/jquery.min.js "></script>
    <!-- Bootstrap tether Core JavaScript -->
    <script src="../Admin Template/assets/libs/popper.js/dist/umd/popper.min.js "></script>
    <script src="../Admin Template/assets/libs/bootstrap/dist/js/bootstrap.min.js "></script>
    <!-- ============================================================== -->
    <!-- This page plugin js -->
    <!-- ============================================================== -->
    <script>
        $(".preloader ").fadeOut();
    </script>

</asp:Content>
