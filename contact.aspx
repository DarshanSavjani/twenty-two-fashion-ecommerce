<%@ Page Title="" Language="C#" MasterPageFile="~/User/userhome.Master" AutoEventWireup="true" CodeBehind="contact.aspx.cs" Inherits="_22Store.User.contact1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <!-- Page Header Start -->
    <div class="container-fluid bg-secondary mb-5">
        <div class="d-flex flex-column align-items-center justify-content-center" style="min-height: 300px">
            <h1 class="font-weight-semi-bold text-uppercase mb-3">Contact Us</h1>
            <div class="d-inline-flex">
                <p class="m-0"><a href="index.aspx">Home</a></p>
                <p class="m-0 px-2">-</p>
                <p class="m-0">Contact</p>
            </div>
        </div>
    </div>
    <!-- Page Header End -->


    <!-- Contact Start -->
    <div class="container-fluid pt-5">
        <div class="text-center mb-4">
            <h2 class="section-title px-5"><span class="px-2">Send Your Feedback & Contact Info and Store Detail</span></h2>
        </div>
        <div class="row px-xl-5">
            <div class="col-lg-7 mb-5">
                <!-- feedback form>-->
       <div class="feedback-form-container">
    <h2 class="feedback-form-header mb-4 ">Feedback Form</h2>
    <form>
      <div class="mb-3">
        <label for="fullName" class="form-label mt-2"  >Full Name</label>
          <asp:TextBox ID="name" runat="server"  class="form-control"  placeholder="Enter your full name" ></asp:TextBox>
       <!-- <input type="text" class="form-control" id="fullName" placeholder="Enter your full name" required>-->
      </div>
      <div class="mb-3">
        <label for="emailAddress" class="form-label mt-2">Email Address</label>
            <asp:TextBox ID="email" runat="server" class="form-control" placeholder="Enter your email address"  ></asp:TextBox>
       <!-- <input type="email" class="form-control" id="emailAddress" placeholder="Enter your email address" required>-->
      </div>
      <div class="mb-3">
        <label for="feedbackMessage" class="form-label mt-2">Feedback</label>
           <asp:TextBox ID="feedback" runat="server" class="form-control" placeholder="Enter your feedback" TextMode="MultiLine"></asp:TextBox>
       <!-- <textarea class="form-control" id="feedbackMessage" rows="5" placeholder="Enter your feedback" required></textarea>-->
      </div>
      <div class="d-grid gap-2 text-right">
          <asp:Button ID="Button1" runat="server"  class="btn btn-primary btn-lg"   UseSubmitBehavior="false" Text="Submit" OnClick="Button1_Click1" />
       <!-- <button type="submit" class="btn btn-primary btn-lg">Submit Feedback</button>-->
      </div>
    </form>
    <div class="feedback-form-footer">
        <p><asp:Label ID="lb1" runat="server" Text="Your Valueble Feedback Has Been Successfully Submitted." Visible="false" Font-Size="X-Large"></asp:Label></p>
      <p>Thank you for your feedback!</p>
    </div>
  </div>
       <!-- feedback form end -->
            </div>
            <div class="col-lg-5 mb-5">
                <h5 class="font-weight-semi-bold mb-3">Get In Touch</h5>
                <p>Justo sed diam ut sed amet duo amet lorem amet stet sea ipsum, sed duo amet et. Est elitr dolor elitr erat sit sit. Dolor diam et erat clita ipsum justo sed.</p>
                <div class="d-flex flex-column mb-3">
                    <h5 class="font-weight-semi-bold mb-3">Store 1</h5>
                    <p class="mb-2"><i class="fa fa-map-marker-alt text-primary mr-3"></i>MG Road ,Ahmedabad, India</p>
                    <p class="mb-2"><i class="fa fa-envelope text-primary mr-3"></i>22storeah@Gmail.com</p>
                    <p class="mb-2"><i class="fa fa-phone-alt text-primary mr-3"></i>+91 34567 89000</p>
                </div>
                <div class="d-flex flex-column">
                    <h5 class="font-weight-semi-bold mb-3">Store 2</h5>
                    <p class="mb-2"><i class="fa fa-map-marker-alt text-primary mr-3"></i>MG Road Shop no 2, Surat, India</p>
                    <p class="mb-2"><i class="fa fa-envelope text-primary mr-3"></i>22storesu@Gmail.com</p>
                    <p class="mb-0"><i class="fa fa-phone-alt text-primary mr-3"></i>+91 34567 88890</p>
                </div>
            </div>
        </div>
    </div>
    <!-- Contact End -->


</asp:Content>
