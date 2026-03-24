<%@ Page Title="" Language="C#" MasterPageFile="~/User/userhome.Master" AutoEventWireup="true" CodeBehind="productdetail.aspx.cs" Inherits="_22Store.User.productdetail" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

   <!-- Page Header Start -->
<div class="container-fluid bg-secondary mb-5">
    <div class="d-flex flex-column align-items-center justify-content-center" style="min-height: 300px">
        <h1 class="font-weight-semi-bold text-uppercase mb-3">Shop Detail</h1>
        <div class="d-inline-flex">
            <p class="m-0"><a href="">Home</a></p>
            <p class="m-0 px-2">-</p>
            <p class="m-0">Shop Detail</p>
        </div>
    </div>
</div>
<!-- Page Header End -->



    


          

    <div class="container">

<!-- content -->
             <asp:Repeater ID="Repeater1" runat="server"  OnItemCommand="Repeater1_ItemCommand" >
<ItemTemplate>
<section class="py-5">
  <div class="container">
    <div class="row gx-5">
      <aside class="col-lg-6">
        <div class="border rounded-4 mb-3 d-flex justify-content-center">
          <a data-fslightbox="mygalley" class="rounded-4" target="_blank" data-type="image" href="https://bootstrap-ecommerce.com/bootstrap5-ecommerce/images/items/detail1/big.webp">
            <!--<img style="max-width: 100%; max-height: 100vh; margin: auto;" class="rounded-4 fit" src="../ProductImages/logo1.jpg" />-->
              <asp:Image ID="Image1" style="max-width: 100%; max-height: 100vh; margin: auto;" runat="server" class="rounded-4 fit"  ImageUrl='<%#Eval("itemimage") %>' />
          </a>
        </div>
      
        <!-- thumbs-wrap.// -->
        <!-- gallery-wrap .end// -->
      </aside>
      <main class="col-lg-6">
        <div class="ps-lg-3">
          <h4 class="title text-dark">
              <asp:Label ID="Label2" runat="server"  Text='<%#Eval("itemname") %>'></asp:Label>
            <!--Quality Men's Hoodie for Winter, Men's Fashion <br /> -->
            
          </h4>
          <div class="d-flex flex-row my-3">
            <div class="text-warning mb-1 me-2">
              <i class="fa fa-sta   r"></i>
              <i class="fa fa-star"></i>
              <i class="fa fa-star"></i>
              <i class="fa fa-star"></i>
              <i class="fas fa-star-half-alt"></i>
              <span class="ms-1">
                4.5
              </span>
            </div>
            <span class="text-muted"><i class="fas fa-shopping-basket fa-sm mx-1"></i>154 orders</span>
            <span class="text-success ms-2">In stock</span>
          </div>

          <div class="mb-3">
            <span class="h2">
               <!-- $75.00-->
                 <asp:Label ID="Label3"  runat="server"   Text='<%#Eval("itemprice") %>'></asp:Label>₹
            </span>
           <!-- <span class="text-muted">/per box</span> -->
          </div>
            <hr />
          <p class="h4">
               <asp:Label ID="Label1" runat="server"   class="card-title text-dark" Text='<%#Eval("itemsdescription") %>'></asp:Label>
          </p>
            <hr />
          <div class="row">
            
            <dt class="col-3">Color</dt>
            <dd class="col-9">
            <asp:Label ID="Label4" runat="server"   class="card-title fs-1 text-danger" Text='<%#Eval("itemcolor") %>'></asp:Label>
            </dd>

            <dt class="col-3">Material</dt>
            <dd class="col-9">
                <asp:Label ID="Label5" runat="server"   class="card-title fs-1 text-danger" Text='<%#Eval("itemsmaterial") %>'></asp:Label>
            </dd>

            <dt class="col-3">Brand</dt>
            <dd class="col-9">
            <asp:Label ID="Label6" runat="server"   class="card-title fs-1 text-danger" Text='<%#Eval("itembrand") %>'></asp:Label>
            </dd>
          </div>

          <hr />

          <div class="row mb-4">
            <div class="col-md-4 col-6">
              <label class="mb-2">Size</label>
              <select class="form-select border border-secondary mt-4 ms-2" style="height: 35px;">
                <option><%#Eval("itemsize") %></option>
                
              </select>
            </div>
            <!-- col.// -->
            <div class="col-md-4 col-6 mb-3">
              <label class="mb-2 d-block">Quantity</label>
              <div class="input-group mb-3" style="width: 170px;">
                  <asp:DropDownList ID="DropDownList1" runat="server">
                   
                   <asp:ListItem Enabled="true" Text="1" Value="1"></asp:ListItem>
                  <asp:ListItem Text="2" Value="2"></asp:ListItem>
                  <asp:ListItem Text="3" Value="3"></asp:ListItem>
                  <asp:ListItem Text="4" Value="4"></asp:ListItem>
                  <asp:ListItem Text="5" Value="5"></asp:ListItem>
                   </asp:DropDownList>

              </div>
            </div>
          </div>
            <hr />
          <a href="productpage.aspx" class="btn btn-warning shadow-0"> Go Back </a>
            <asp:Button ID="Button2"  class="btn btn-primary shadow-0" runat="server" Text="Add To Cart" CommandName="Delete" UseSubmitBehavior="false"  CommandArgument='<% #Eval("Id") %>'  />
        </div>
      </main>
    </div>
  </div>
</section>
<!-- content -->

<section class="bg-light border-top py-4">
  <div class="container">
    <div class="row gx-4">
      <div class="col-lg-12  mb-4">
        <div class="border rounded-2 px-3 py-2 bg-white">
          <!-- Pills navs -->
          <ul class="nav nav-pills nav-justified mb-3" id="ex1" role="tablist">
            <li class="nav-item d-flex" role="presentation">
              <a class="nav-link d-flex align-items-center justify-content-center w-100 active" id="ex1-tab-1" data-mdb-toggle="pill" href="#ex1-pills-1" role="tab" aria-controls="ex1-pills-1" aria-selected="true">Specification</a>
            </li>
          </ul>
          <!-- Pills navs -->

          <!-- Pills content -->
          <div class="tab-content" id="ex1-content">
            <div class="tab-pane fade show active" id="ex1-pills-1" role="tabpanel" aria-labelledby="ex1-tab-1">
              <p>
              
              </p>
             
             
            </div>
           
          <!-- Pills content -->
        </div>


    </div>
  </div>

</section>
            </ItemTemplate>
</asp:Repeater>
</div>

        
 


   
</asp:Content>
