<%@ Page Title="" Language="C#" MasterPageFile="~/User/userhome.Master" AutoEventWireup="true" CodeBehind="cart.aspx.cs" Inherits="_22Store.User.cart1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

     <!-- Page Header Start -->
    <div class="container-fluid bg-secondary mb-5">
        <div class="d-flex flex-column align-items-center justify-content-center" style="min-height: 300px">
            <h1 class="font-weight-semi-bold text-uppercase mb-3">Shopping Cart</h1>
            <div class="d-inline-flex">
                <p class="m-0"><a href="index.aspx">Home</a></p>
                <p class="m-0 px-2">-</p>
                <p class="m-0">Shopping Cart</p>
            </div>
        </div>
    </div>
    <!-- Page Header End -->


   <!-- Cart Start -->
    <div class="container-fluid pt-5">
        <div class="row px-xl-5">
            <div class="col-lg-8 table-responsive mb-5">
                <table class="table table-bordered text-center mb-0">
                    <thead class="bg-secondary text-dark">
                        <tr>
                            <th>Products</th>     
                            <th>Quantity</th>
                            <th>Total</th>
                            <th>Remove</th>
                        </tr>
                    </thead>
                    <tbody class="align-middle">
                        

         <asp:Repeater ID="Repeater1" runat="server"  OnItemCommand="Repeater1_ItemCommand" >
<ItemTemplate>
                        <tr>
                            <td class="align-middle"><asp:Image ID="Image1" runat="server" ImageUrl='<%#Eval("ProductImage") %>' alt="" style="width: 50px;" /> <asp:Label ID="Label1" runat="server"  Text='<%#Eval("ProductName") %>'></asp:Label></td>
                           
                            <td class="align-middle">
                               <asp:Label ID="Label3" runat="server"  Text='<%#Eval("ProductQuantity") %>'></asp:Label>
                            </td>
                            <td class="align-middle"> ₹<asp:Label ID="Label2" runat="server"  Text='<%#Eval("ProductPrice") %>'></asp:Label></td>



                            <td class="align-middle"> <asp:Button ID="Button2" class="btn btn-sm btn-primary"  CommandName="Delete" runat="server" UseSubmitBehavior="false"  Text="❌" CommandArgument='<%#Eval("Id") %>' /></td>
                        </tr>

                                                </ItemTemplate>
</asp:Repeater>
                    </tbody>
                </table>
            </div>
            <div class="col-lg-4">
                <form class="mb-5" action="">
                    <div class="input-group">
                        <input type="text" class="form-control p-4" placeholder="Coupon Code">
                        <div class="input-group-append">
                            <button class="btn btn-primary">Apply Coupon</button>
                        </div>
                    </div>
                </form>
                <div class="card border-secondary mb-5">
                    <div class="card-header bg-secondary border-0">
                        <h4 class="font-weight-semi-bold m-0">Cart Summary</h4>
                    </div>
                    <div class="card-body">
                        <div class="d-flex justify-content-between mb-3 pt-1">
                            <h6 class="font-weight-medium">Subtotal</h6>
                            <h6 class="font-weight-medium">₹<asp:Label ID="Label5" runat="server"  Text=""></asp:Label>(0% Gst)</h6>
                        </div>
                       
                    </div>
                    <div class="card-footer border-secondary bg-transparent">
                        <div class="d-flex justify-content-between mt-2">
                            <h5 class="font-weight-bold">Total</h5>
                            <h5 class="font-weight-bold">₹<asp:Label ID="Label6" runat="server"  Text=""></asp:Label></h5>
                        </div>
                        <asp:Button ID="Button1" runat="server" class="btn btn-block btn-primary my-3 py-3" Text="Proceed To Checkout" UseSubmitBehavior="false"  OnClick="Button1_Click1" />
                        
                    </div>
                </div>
            </div>
        </div>
    </div>
    <!-- Cart End -->



         

</asp:Content>
