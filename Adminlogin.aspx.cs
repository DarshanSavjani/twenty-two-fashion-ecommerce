using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Reflection.Emit;


namespace _22Store.Admin
{
    public partial class Adminlogin : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
           
        }
        string sql; int row;

        protected void Button1_Click(object sender, EventArgs e)
        {
            try
            {
              
                SqlConnection con = new SqlConnection("Data Source = (LocalDB)\\MSSQLLocalDB; AttachDbFilename = D:\\22StoreDarshanSavjani\\22Store\\22Store\\App_Data\\22storedb.mdf; Integrated Security = True");
                  
         
                con.Open(); // connection open  
                            // sql query  
                sql = "select *  from adminlogin where  Adminuser='" + username.Text + "' and Password='" + password.Text + "'";
                SqlCommand cmd = new SqlCommand(sql, con);
                SqlDataReader rdr = cmd.ExecuteReader();
                if (rdr.Read()) { 
                Session["Name"] = rdr["Adminuser"].ToString();
                Response.Redirect("Dashboard.aspx");
                }
                else
                error.Visible = true;
                error.Text = "Username or Password is invalid...";
                username.Text = String.Empty;
                password.Text = String.Empty;
                
            }
            catch (Exception ex)
            {

                Response.Write(ex.Message + " " + sql ); ;
            }
        }
    }
}