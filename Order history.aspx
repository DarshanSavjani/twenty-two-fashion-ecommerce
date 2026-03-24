<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/adminhome.Master" AutoEventWireup="true" CodeBehind="Order history.aspx.cs" Inherits="_22Store.Admin.Order_history" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
        <div class="container mt-3">
  <h1 class="text-info">Order List 📃 <asp:Label ID="lbc" runat="server" Text=""  CssClass="m-5 "></asp:Label></h1> 

  <p> You can now check a user and delete a user</p>            
  <table class="table table-hover" >
    <thead>
      <tr>
        <th><asp:Label ID="Label1" runat="server" CssClass="text-dark" Text="Firstname"></asp:Label></th>
        <th><asp:Label ID="Label2" runat="server" CssClass="text-dark" Text="Lastname"></asp:Label></th>
       <th><asp:Label ID="Label6" runat="server" CssClass="text-dark" Text="Email"></asp:Label></th>
          <th><asp:Label ID="Label3" runat="server" CssClass="text-dark" Text="Number"></asp:Label></th>
          <th><asp:Label ID="Label4" runat="server" CssClass="text-dark" Text="Address"></asp:Label></th>
          <th><asp:Label ID="Label5" runat="server" CssClass="text-dark" Text="Contry"></asp:Label></th>
          <th><asp:Label ID="Label12" runat="server" CssClass="text-dark" Text="City"></asp:Label></th>
          <th><asp:Label ID="Label13" runat="server" CssClass="text-dark" Text="State"></asp:Label></th>
          <th><asp:Label ID="Label14" runat="server" CssClass="text-dark" Text="Code"></asp:Label></th>
        
       

      </tr>
    </thead>
    <tbody>
         
      <tr>
        <td><asp:Label ID="Label7" runat="server"  Text="Darshan"></asp:Label></td>
        <td><asp:Label ID="Label8" runat="server" Text="Savjani" ></asp:Label></td>
        <td><asp:Label ID="Label9" runat="server" Text="darshan@gmali.com"></asp:Label></td>
        <td><asp:Label ID="Label10" runat="server" Text="9898194755"></asp:Label></td>
        <td><asp:Label ID="Label11" runat="server" Text="Chhaya chwoki road"></asp:Label></td>
        <td><asp:Label ID="Label15" runat="server" Text="India"></asp:Label></td>       
        <td><asp:Label ID="Label16" runat="server" Text="Porbandar"></asp:Label></td>
        <td><asp:Label ID="Label17" runat="server" Text="Gujarat"></asp:Label></td>
          <td><asp:Label ID="Label18" runat="server" Text="360575"></asp:Label></td>
        <td><asp:ImageButton ID="ImageButton1" ImageUrl="~/buttonimg/delete.png" Width="30" CssClass="ml-1" Height="30"  runat="server" /></td>
        <!--<td> <asp:Button ID="Button2"  class="btn btn-primary btn-block border-0 py-" style=" margin-top:20px;" runat="server" Text="Delete" CommandName="Delete" CommandArgument='<% #Eval("Id") %>'  /></td>-->
      </tr>
        

   
  </table>
</div>
</asp:Content>
