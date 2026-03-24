using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

namespace _22Store.User
{
    public partial class userlogin : System.Web.UI.Page
    {

        string sql; int row;
        protected void Page_Load(object sender, EventArgs e)
        {
            
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            try
            {

                SqlConnection con = new SqlConnection("Data Source = (LocalDB)\\MSSQLLocalDB; AttachDbFilename = D:\\22StoreDarshanSavjani\\22Store\\22Store\\App_Data\\22storedb.mdf; Integrated Security = True");


                con.Open(); // connection open  
                            // sql query  
                sql = "select *  from userregister where  EmailAddress='" + Email.Text + "' and Password='" + password.Text + "'";
                SqlCommand cmd = new SqlCommand(sql, con);
                SqlDataReader rdr = cmd.ExecuteReader();
                if (rdr.Read())
                {
                    Session["Name"] = rdr["FirstName"].ToString();
                    Session["Email"] = rdr["EmailAddress"].ToString();
                    Response.Redirect("index.aspx");
                }
                else
                user.Visible = true;
                user.Text = "Username or Password is invalid...";
                Email.Text = String.Empty;
                password.Text = String.Empty;

            }
            catch (Exception ex)
            {

                Response.Write(ex.Message + " " + sql); ;

            }
        }
    }
}