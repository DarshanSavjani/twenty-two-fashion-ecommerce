using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Reflection.Emit;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace _22Store.User
{
    public partial class cart1 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!Page.IsPostBack)
            {
                
                DLbind();
                displaytotal();
                
            }
        }
        protected void DLbind()
        {
            string sql = "";
            SqlConnection con = new SqlConnection("Data Source = (LocalDB)\\MSSQLLocalDB; AttachDbFilename = D:\\22StoreDarshanSavjani\\22Store\\22Store\\App_Data\\22storedb.mdf; Integrated Security = True");
            con.Open(); // connection open  
                        // sql query  
            string email = Session["Name"].ToString();
            sql = "select * from CartTable where UserName='" + email + "'";
            SqlCommand cmdd = new SqlCommand(sql, con);

            SqlDataAdapter da = new SqlDataAdapter(sql, con);
            DataSet ds = new DataSet();
            da.Fill(ds);
            Repeater1.DataSource = ds.Tables[0];
            Repeater1.DataBind();

            con.Close(); // connection close  


        }
        private void displaytotal()
        {
            SqlConnection con = new SqlConnection("Data Source = (LocalDB)\\MSSQLLocalDB; AttachDbFilename = D:\\22StoreDarshanSavjani\\22Store\\22Store\\App_Data\\22storedb.mdf; Integrated Security = True");

            con.Open();
            string query = "SELECT SUM(ProductPrice)  FROM CartTable WHERE UserName='" + Session["Name"].ToString() + "'";
            SqlCommand cmd = new SqlCommand(query, con);
            SqlDataAdapter dAdapter = new SqlDataAdapter(query, con);
            DataTable source = new DataTable();
            dAdapter.Fill(source);
            Label5.Text = cmd.ExecuteScalar().ToString();
            Session["price"] = Label5.Text;
            Label6.Text = Label5.Text;

        }

        

        string sqlQuery = "";
        string queryf = "";
        protected void Repeater1_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "Delete")
            {

                try
                {



                    SqlConnection con = new SqlConnection("Data Source = (LocalDB)\\MSSQLLocalDB; AttachDbFilename = D:\\22StoreDarshanSavjani\\22Store\\22Store\\App_Data\\22storedb.mdf; Integrated Security = True");

                    queryf = "DELETE FROM CartTable WHERE id=" + e.CommandArgument.ToString();
                    SqlCommand cmd = new SqlCommand(queryf, con);
                    con.Open();
                    cmd.ExecuteNonQuery();
                    con.Close();
                    Response.Redirect("cart.aspx");


                }
                catch (Exception ex)
                {

                    Response.Write("Opss !" + ex.Message + "<br>" + queryf);
                }

            }


        }

        
        protected void Button1_Click1 (object sender, EventArgs e)
        {
            Response.Redirect("checkout.aspx");
        }
    }
}