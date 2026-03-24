using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace _22Store.User
{
    public partial class productpage : System.Web.UI.Page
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
            sql = "select * from Addproduct";
            SqlCommand cmd = new SqlCommand(sql, con);
            SqlDataReader reader = cmd.ExecuteReader();
            Repeater1.DataSource = reader;
            Repeater1.DataBind();

            //Label3.Text += reader["password"].ToString();
            con.Close(); // connection close  
        }

       



        protected void Repeater1_ItemCommand(object source, RepeaterCommandEventArgs e)
         {
             if (e.CommandName == "Delete")
             {
                 Label Label3 = e.Item.FindControl("Label3") as Label;
                 Session["ProductId"] = Label3.Text;
                Response.Redirect("productdetail.aspx");
             }
         }
    }
}