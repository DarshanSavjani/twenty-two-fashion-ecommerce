<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/adminhome.Master" AutoEventWireup="true" CodeBehind="productmanage.aspx.cs" Inherits="_22Store.Admin.productmanage" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">



     <div class="row">
              <!-- data list control -->
              <asp:DataList ID="DataList1" runat="server" RepeatDirection="Horizontal"  RepeatColumns="4"  class="m-auto" onitemcommand="DataList1_ItemCommand" >
                  <HeaderStyle BackColor="black" Font-Bold="true" Font-Size="Large" ForeColor="White" HorizontalAlign="Center" />
                      <ItemTemplate>
                           <div class="card bg-gradient text-white m-3 rounded" style="width: auto; ">
                              <asp:Image ID="Image1" runat="server" class="card-img-top ms-1"  ImageUrl='<%#Eval("itemimage") %>' Width="250" Height="300"/>
                                   <div class="card-body border-left border-right text-center p-0 pt-4 pb-3">
                                       <h6><asp:Label ID="Label2" runat="server"   class="card-title fs-1 text-dark" Text='<%#Eval("itemname") %>'></asp:Label><h6 />
                                           <hr />
                                          <span class="text-danger fw-bold h5 p-2 ">₹</span><asp:Label ID="Label3"  runat="server"  class="card-title fs-2 text-dark"  Text='<%#Eval("itemprice") %>'></asp:Label> <br />
                                           <br />
                                           <asp:ImageButton ID="ImageButton1" ImageUrl="~/buttonimg/delete.png" Height="30" Width="30"  runat="server" CommandName="Delete" CommandArgument='<% #Eval("id") %>' />
                                             
                                            <asp:Label ID="Label1" runat="server" Text='<% #Eval("id") %>'  Visible="false"></asp:Label>
                                          </div>
                                        </div>
                     </ItemTemplate>
             </asp:DataList>
      <!-- data list end -->
         </div>
</asp:Content>
