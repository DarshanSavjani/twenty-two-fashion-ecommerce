using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace _22Store.User
{
    public partial class productdetail : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {


            if (!Page.IsPostBack)
            {
                DLbind();




            }
            {


            }
        }

        protected void DLbind()
        {
            string sql = "";
            SqlConnection con = new SqlConnection("Data Source=(LocalDB)\\MSSQLLocalDB;AttachDbFilename=D:\\22StoreDarshanSavjani\\22Store\\22Store\\App_Data\\22storedb.mdf;Integrated Security=True");
            con.Open(); // connection open  
                        // sql query  
            sql = "select * from Addproduct where Id='" + Session["ProductId"].ToString() + "'";
            SqlCommand cmd = new SqlCommand(sql, con);
            SqlDataReader reader = cmd.ExecuteReader();
            Repeater1.DataSource = reader;
            Repeater1.DataBind();

            //Label3.Text += reader["password"].ToString();
            con.Close(); // connection close  
        }

        string q3 = "";
        int r3;
        protected void Repeater1_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "Delete")
            {

                try
                {
                    // image control find with its propety
                    string img = ((Image)e.Item.FindControl("Image1")).ImageUrl;
                    // item name find
                    Label ProductName = e.Item.FindControl("Label2") as Label;
                    // item price find
                    // Label ProductPrice = e.Item.FindControl("Label3") as Label;
                    string ProductPrice = ((Label)e.Item.FindControl("Label3")).Text;
                    // button find
                    Button btnselect = e.Item.FindControl("Button2") as Button;
                    // Quantity
                    string Quantity = ((DropDownList)e.Item.FindControl("DropDownList1")).SelectedItem.Text;

                    int a = Convert.ToInt32(ProductPrice);
                    int b = Convert.ToInt32(Quantity);
                    int FinalPrice = a * b;


                    //      Response.Write(Label1.Text);
                    SqlConnection con = new SqlConnection("Data Source = (LocalDB)\\MSSQLLocalDB; AttachDbFilename = D:\\22StoreDarshanSavjani\\22Store\\22Store\\App_Data\\22storedb.mdf; Integrated Security = True");
                    // establish connection  
                    con.Open();
                    // sql query  
                    q3 = "INSERT INTO CartTable(UserName,ProductImage,ProductName,ProductPrice,ProductQuantity) VALUES ('" + Session["Name"].ToString() + "','" + img + "','" + ProductName.Text + "','" + FinalPrice + "','" + Quantity + "')";
                   
                    SqlCommand cmd = new SqlCommand(q3, con);
                    r3 = (int)cmd.ExecuteNonQuery(); // cast into integer and ExecuteScalar() get single value from database.   
                    con.Close(); // connection close  
                    if (r3 > 0)
                    {
                        btnselect.Text = "Added To Cart";
                        btnselect.Enabled = false;

                    }


                }
                catch (Exception ex)
                {

                    Response.Write("" + ex.Message + "<br>" + q3);
                }

            }
        }
    }
}
      