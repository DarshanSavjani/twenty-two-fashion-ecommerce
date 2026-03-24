<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/adminhome.Master" AutoEventWireup="true" CodeBehind="additems.aspx.cs" Inherits="_22Store.Admin.additems" %>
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
                    <h2 class="mt-3 text-center">Add Items</h2>
                    
                    <form class="mt-4">
                        <div class="row">
                            <div class="col-lg-12">
                                <div class="form-group">
                                    <label class="text-dark" for="uname">Items name</label>
                                    <asp:TextBox ID="productname" class="form-control" placeholder="enter your category name" runat="server"></asp:TextBox>
                                   <!-- <input class="form-control" id="uname" type="text"placeholder="enter your username" />-->
                                </div>
                            </div>

                             <div class="col-lg-12">
                                <div class="form-group">
                                    <label class="text-dark" for="uname">Items Image</label>
                                    <asp:FileUpload ID="productimg" class="form-control"  runat="server" />
                                    <!--<asp:TextBox ID="TextBox1" class="form-control" placeholder="enter your category name" runat="server"></asp:TextBox>-->
                                   <!-- <input class="form-control" id="uname" type="text"placeholder="enter your username" />-->
                                </div>
                            </div>
                           

                            <div class="col-lg-12">
                                <div class="form-group">
                                    <label class="text-dark" for="pwd">Items Price</label>
                                     <asp:TextBox ID="productprice" class="form-control" placeholder="enter your Price" runat="server"></asp:TextBox>
                                    
                                 
                                   <!-- <input class="form-control" id="pwd" type="password"placeholder="enter your password"/>-->
                                </div>
                            </div>


                            <div class="col-lg-12">
                              <div class="form-group">
                                  <label class="text-dark" for="pwd">Items Description</label>
                                   <asp:TextBox ID="productdecription" class="form-control" placeholder="enter your Items Description" TextMode="MultiLine" runat="server"></asp:TextBox>
                                  
                               
                                 <!-- <input class="form-control" id="pwd" type="password"placeholder="enter your password"/>-->
                              </div>
                          </div>

                             <div class="col-lg-12">
                                <div class="form-group">
                                    <label class="text-dark" for="pwd">Items category</label>
                                    <asp:DropDownList ID="listcategory" class="form-control" runat="server"></asp:DropDownList>
                                    
                                 
                                   <!-- <input class="form-control" id="pwd" type="password"placeholder="enter your password"/>-->
                                </div>
                            </div>

                            
                             <div class="col-lg-12">
                                <div class="form-group">
                                    <label class="text-dark" for="pwd">Items size</label>


                           
                                    <asp:DropDownList ID="productsize" class="form-control" runat="server">

                                    <asp:ListItem Enabled="true" Text="Select Size"></asp:ListItem>
                                    <asp:ListItem Text="S" Value="S"></asp:ListItem>
                                    <asp:ListItem Text="M" Value="M"></asp:ListItem>
                                    <asp:ListItem Text="XL" Value="XL"></asp:ListItem>
                                    <asp:ListItem Text="XXL" Value="XXL"></asp:ListItem>
                                    </asp:DropDownList>
             
                                    
                                 
                                   <!-- <input class="form-control" id="pwd" type="password"placeholder="enter your password"/>-->
                                </div>
                            </div>

                             <div class="col-lg-12">
                                 <div class="form-group">
                                    <label class="text-dark" for="pwd">Items MRP</label>
                                     <asp:TextBox ID="itemmrp" class="form-control" placeholder="enter your MRP" runat="server"></asp:TextBox>
         
      
        <!-- <input class="form-control" id="pwd" type="password"placeholder="enter your password"/>-->
     </div>
 </div>

                                <div class="col-lg-12">
                                 <div class="form-group">
                                    <label class="text-dark" for="pwd">Items Material</label>
                                     <asp:TextBox ID="productmaterial" class="form-control" placeholder="enter your Material" runat="server"></asp:TextBox>
         
      
                                    <!-- <input class="form-control" id="pwd" type="password"placeholder="enter your password"/>-->
                                 </div>
                                    </div>


                                                             
                               <div class="col-lg-12">
                                <div class="form-group">
                                   <label class="text-dark" for="pwd">Items Color</label>
                                    <asp:TextBox ID="color" class="form-control" placeholder="enter your Color" runat="server"></asp:TextBox>
        
     
       <!-- <input class="form-control" id="pwd" type="password"placeholder="enter your password"/>-->
    </div>
</div>

                                     <div class="col-lg-12">
                                <div class="form-group">
                                   <label class="text-dark" for="pwd">Items Brand</label>
                                    <asp:TextBox ID="brand" class="form-control" placeholder="enter your Brand" runat="server"></asp:TextBox>
        
     
       <!-- <input class="form-control" id="pwd" type="password"placeholder="enter your password"/>-->
    </div>
</div>

                            <div class="col-lg-12 text-center">
                                <asp:Button ID="insert" class="btn btn-block btn-dark" runat="server" Text="ADD"  OnClick="btnadd_Click"  />
                               <!-- <button type="submit" class="btn btn-block btn-dark">Sign In</button>-->
                            </div>

                            <div class="col-lg-12 text-center mt-5">
                                 <asp:Label ID="producterror"  class="text-danger" runat="server" Text="" Visible="false"></asp:Label>
                                Check list your Items? <a  class="text-danger">Is add</a>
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

</asp:Content>
