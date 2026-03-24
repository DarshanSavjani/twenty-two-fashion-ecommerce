<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/adminhome.Master" AutoEventWireup="true" CodeBehind="feedback.aspx.cs" Inherits="_22Store.Admin.feedback" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
            <div class="container mt-3">
  <h1 class="text-info">Feedback <asp:Label ID="lbc" runat="server" Text=""  CssClass="m-5 "></asp:Label></h1> 

  <p> You can now check a user and delete a user</p>            
  <table class="table table-hover" >
    <thead>
      <tr>
        <th><asp:Label ID="Label1" runat="server" CssClass="text-dark" Text="Full Name"></asp:Label></th>
        <th><asp:Label ID="Label2" runat="server" CssClass="text-dark" Text="Email"></asp:Label></th>
       <th><asp:Label ID="Label6" runat="server" CssClass="text-dark" Text="FeedBack"></asp:Label></th>
        
        
       

      </tr>
    </thead>
    <tbody>
         
      <tr>
        <td><asp:Label ID="Label7" runat="server"  Text="Darshan Savjani"></asp:Label></td>
        <td><asp:Label ID="Label8" runat="server" Text="Email" ></asp:Label></td>
        <td><asp:Label ID="Label9" runat="server" Text="This is best website for cloth "></asp:Label></td>
        
          
        <td><asp:ImageButton ID="ImageButton1" ImageUrl="~/buttonimg/delete.png" Width="30" CssClass="ml-1" Height="30"  runat="server" /></td>
        <!--<td> <asp:Button ID="Button2"  class="btn btn-primary btn-block border-0 py-" style=" margin-top:20px;" runat="server" Text="Delete" CommandName="Delete" CommandArgument='<% #Eval("Id") %>'  /></td>-->
      </tr>
        

   
  </table>
</div>
</asp:Content>
