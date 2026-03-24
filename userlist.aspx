<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/adminhome.Master" AutoEventWireup="true" CodeBehind="userlist.aspx.cs" Inherits="_22Store.Admin.userlist" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="container mt-3">
  <h1 class="text-info">User List 📃 <asp:Label ID="lbc" runat="server" Text=""  CssClass="m-5 "></asp:Label></h1> 

  <p> You can now check a user and delete a user</p>            
  <table class="table table-hover" >
    <thead>
      <tr>
        <th><asp:Label ID="Label1" runat="server" CssClass="text-dark" Text="Firstname"></asp:Label></th>
        <th><asp:Label ID="Label2" runat="server" CssClass="text-dark" Text="Lastname"></asp:Label></th>
        <th><asp:Label ID="Label3" runat="server" CssClass="text-dark" Text="Email"></asp:Label></th>
        <th><asp:Label ID="Label4" runat="server" CssClass="text-dark"  Text="Number"></asp:Label></th>
        <th><asp:Label ID="Label5" runat="server" CssClass="text-dark" Text="Password"></asp:Label></th>
        <th><asp:Label ID="Label6" runat="server" CssClass="text-dark" Text="Delete"></asp:Label></th>
       

      </tr>
    </thead>
    <tbody>
         <asp:DataList ID="DataList1" runat="server" RepeatDirection="Horizontal" RepeatLayout="1" class="m-auto" onitemcommand="DataList1_ItemCommand" >
     <HeaderStyle/>
         <ItemTemplate>
      <tr>
        <td><asp:Label ID="Label7" runat="server"  Text='<%# Eval("FirstName") %>'></asp:Label></td>
        <td><asp:Label ID="Label8" runat="server" Text='<%# Eval("LastName") %>' ></asp:Label></td>
        <td><asp:Label ID="Label9" runat="server" Text='<%# Eval("EmailAddress") %>'></asp:Label></td>
        <td><asp:Label ID="Label10" runat="server" Text='<%# Eval("PhoneNumber") %>'></asp:Label></td>
        <td><asp:Label ID="Label11" runat="server" Text='<%# Eval("Password") %>'></asp:Label></td>
       
        <td><asp:ImageButton ID="ImageButton1" ImageUrl="~/buttonimg/delete.png" Width="30" CssClass="ml-1" Height="30"  CommandName="Delete" CommandArgument='<% #Eval("Id") %>' runat="server" /></td>
        <!--<td> <asp:Button ID="Button2"  class="btn btn-primary btn-block border-0 py-" style=" margin-top:20px;" runat="server" Text="Delete" CommandName="Delete" CommandArgument='<% #Eval("Id") %>'  /></td>-->
      </tr>
        </ItemTemplate>
</asp:DataList>

   
  </table>
</div>

</asp:Content>
