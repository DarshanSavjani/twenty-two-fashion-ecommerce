<%@ Page Title="" Language="C#" MasterPageFile="~/User/userhome.Master" AutoEventWireup="true" CodeBehind="checkout.aspx.cs" Inherits="_22Store.User.checkout1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">


<!-- Page Header Start -->
    <div class="container-fluid bg-secondary mb-5">
        <div class="d-flex flex-column align-items-center justify-content-center" style="min-height: 300px">
            <h1 class="font-weight-semi-bold text-uppercase mb-3">Checkout</h1>
            <div class="d-inline-flex">
                <p class="m-0"><a href="productpage.aspx">Home</a></p>
                <p class="m-0 px-2">-</p>
                <p class="m-0">Checkout</p>
            </div>
        </div>
    </div>
    <!-- Page Header End -->

    <!-- Checkout Section Begin -->
    <section class="checkout spad">
        <div class="container">
            <div class="checkout__form">
                <form action="#">
                    <div class="row">
                        <div class="col-lg-8 col-md-6">
                            <h6 class="coupon__code"><span class="icon_tag_alt"></span> Have a coupon? <a href="#">Click
                            here</a> to enter your code</h6>
                            <h6 class="checkout__title">Billing Details</h6>

                            <div class="row">
                                <div class="col-lg-6">
                                    <div class="checkout__input">
                                        <p>Fist Name<span>*</span></p>
                                        <asp:TextBox ID="TextBox1" runat="server" Font-Bold="true" ForeColor="Black" ReadOnly="true"></asp:TextBox>
                                        <p> <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="Must Required..." ControlToValidate="TextBox1"></asp:RequiredFieldValidator></p>
                                       <!-- <input type="text">-->
                                    </div>
                                </div>

                                <div class="col-lg-6">
                                    <div class="checkout__input">
                                        <p>Last Name<span>*</span></p>
                                         <asp:TextBox ID="TextBox2" runat="server" Font-Bold="true" ForeColor="Black" ReadOnly="true"></asp:TextBox>
                                         <p>
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="Must Required..." ControlToValidate="TextBox2"></asp:RequiredFieldValidator></p>
                                       <!-- <input type="text">-->
                                    </div>

                                </div>
                            </div>


                            <div class="checkout__input">
                                <p>Country<span>*</span></p>
                                  <asp:TextBox ID="TextBox3" runat="server" Text="IND" Enabled="False" ForeColor="Black" Font-Bold="true"></asp:TextBox>
                                
                                <!--<input type="text">-->
                            </div>
                            <div class="checkout__input">
                                <p>Address<span>*</span></p>
                                <asp:TextBox ID="TextBox4" runat="server"  placeholder="Street Address" ForeColor="Black" Font-Bold="true"></asp:TextBox>
                                 <p>
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ErrorMessage="Must Required..." ControlToValidate="TextBox4"></asp:RequiredFieldValidator></p>
                                <asp:TextBox ID="TextBox5" runat="server"  placeholder="Apartment name or house no" ForeColor="Black" Font-Bold="true"></asp:TextBox>
                                 <p>
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ErrorMessage="Must Required..." ControlToValidate="TextBox5"></asp:RequiredFieldValidator></p>

                                <!--<input type="text" placeholder="Street Address" class="checkout__input__add">
                                <input type="text" placeholder="Apartment, suite, unite ect (optinal)">-->
                            </div>
                            <div class="checkout__input">
                                <p>Town/City<span>*</span></p>
                                <asp:TextBox ID="TextBox6" runat="server"  placeholder="Town/City" ForeColor="Black" Font-Bold="true"></asp:TextBox>
                                 <p>
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ErrorMessage="Must Required..." ControlToValidate="TextBox6"></asp:RequiredFieldValidator></p>
                               <!-- <input type="text">-->
                            </div>
                            <div class="checkout__input">
                                <p>Country/State<span>*</span></p>
                                <asp:TextBox ID="TextBox7" runat="server"  placeholder="State" ForeColor="Black" Font-Bold="true"></asp:TextBox>
                                 <p>
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server" ErrorMessage="Must Required..." ControlToValidate="TextBox7"></asp:RequiredFieldValidator></p>
                               <!-- <input type="text">-->
                            </div>
                            <div class="checkout__input">
                                <p>Postcode / ZIP<span>*</span></p>
                                <asp:TextBox ID="TextBox8" runat="server" TextMode="Number" placeholder="ex - 360575" ForeColor="Black" Font-Bold="true"></asp:TextBox>
                                 <p>
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator8" runat="server" ErrorMessage="Must Required..." ControlToValidate="TextBox8"></asp:RequiredFieldValidator></p>
                               <!-- <input type="text">-->
                            </div>
                            <div class="row">
                                <div class="col-lg-6">
                                    <div class="checkout__input">
                                        <p>Phone<span>*</span></p>
                                         <asp:TextBox ID="TextBox9" runat="server" TextMode="Number" placeholder="Enter 10 Digit No" Font-Bold="true" ForeColor="Black" ReadOnly="true"></asp:TextBox>
                                        <p><asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ErrorMessage="Please Enter Valid Phone Number" ControlToValidate="TextBox9" ValidationExpression="[0-9]{10}"></asp:RegularExpressionValidator></p>
                                        <!--<input type="text">-->
                                    </div>
                                </div>
                                <div class="col-lg-6">
                                    <div class="checkout__input">
                                        <p>Email<span>*</span></p>
                                         <asp:TextBox ID="TextBox10" runat="server" TextMode="Email" placeholder="ex - example@gmail.com" Font-Bold="true" ForeColor="Black" ReadOnly="true"></asp:TextBox>
                                        <p>
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator9" runat="server" ErrorMessage="Must Required..." ControlToValidate="TextBox10"></asp:RequiredFieldValidator></p>
                                        <!--<input type="text">-->
                                    </div>
                                </div>
                            </div>
                           
                            
                                
                            <div class="checkout__input">
                                <p>Order notes<span>*</span></p>
                                <input type="text"
                                placeholder="Notes about your order, e.g. special notes for delivery.">
                            </div>
                        </div>
                        <div class="col-lg-4 col-md-6">
                            <div class="checkout__order">
                                <h2 class="fw-bold text-center">YOUR ORDER</h2>
                                <table class="table">
                                      <thead>
                                        <tr>
                                          <th scope="col" class="text-center">Products</th>
                                         
                                        </tr>
                                      </thead>
                                      <tbody>
                                        <tr>
                                             
 <asp:Repeater ID="Repeater1" runat="server">
<ItemTemplate>
                
                                          <td> - <asp:Label ID="Label1" runat="server"  class="fw-bold fs-3" Text='<%#Eval("ProductName") %>' Font-Bold="true" ForeColor="#000099"></asp:Label></td>
                                         
    
                
                                        </tr>
                                      </tbody>
                                                                                                                                 </ItemTemplate>
</asp:Repeater> 
                                    </table>
                                <!--<ul class="checkout__total__products">
                                    <li>01. Vanilla salted caramel <span>$ 300.0</span></li>
                                    <li>02. German chocolate <span>$ 170.0</span></li>
                                    <li>03. Sweet autumn <span>$ 170.0</span></li>
                                    <li>04. Cluten free mini dozen <span>$ 110.0</span></li>
                                </ul>-->
                                <ul class="checkout__total__all">
                                    <li>Subtotal <span> ₹<asp:Label ID="Label4" runat="server" Text='<%#Eval("ProductPrice") %>' Font-Bold="true"></asp:Label> </span></li>
                                    <li>Total <span> ₹<asp:Label ID="Label5" runat="server"  Text='<%#Eval("ProductPrice") %>'></asp:Label></span></li>
                                </ul>
                               
                                <div class="checkout__input__checkbox">
                                    <label for="paypal">
                                        Cash On Delivery
                                        <asp:CheckBox ID="CheckBox1"  runat="server" Checked />
                                       <!-- <input type="checkbox" id="paypal">-->
                                        <span class="checkmark"></span>
                                    </label>
                                </div>
                                <asp:Button ID="Button1"  class="btn btn-primary btn-block border-0 py-3"  runat="server"  Text="PLACE ORDER"  UseSubmitBehavior="false"  OnClick="Button1_Click"  />
                                 <asp:Label ID="Label6" runat="server" Text="Do You Want To Download Invoice ?" ForeColor="Red" Visible="false" class="mt-3 fs-3" ></asp:Label>

                                <div class="row">
                                    <div class="text-left">
                                        <asp:Button ID="Button2"  class="btn btn-dark btn-lg ms-5" runat="server" Text="No"  UseSubmitBehavior="false"   Visible="false" />
                                    </div>
                                    <div class="text-right">
                                        <asp:Button ID="Button3"  class="btn btn-success btn-lg me-5" runat="server" Text="Yes" Visible="false"  UseSubmitBehavior="false"  OnClick="Button3_Click"  />
                                    </div>
                                
                                <!--<button type="submit" class="site-btn">PLACE ORDER</button>-->
                               </div>
                            </div>
                        </div>
                    </div>
                </form>
            </div>
        </div>
    </section>
    <!-- textbox that gets the item name from the cart table -->
      <div>
          <asp:TextBox ID="TextBox11" runat="server" Visible="false"></asp:TextBox>
          <asp:TextBox ID="TextBox12" runat="server" Visible="false"></asp:TextBox>
          <asp:TextBox ID="TextBox13" runat="server" Visible="false"></asp:TextBox>
        </div>






  

</asp:Content>