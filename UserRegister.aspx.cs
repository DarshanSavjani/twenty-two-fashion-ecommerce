using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Reflection.Emit;

namespace _22Store.User
{
    public partial class UserRegister : System.Web.UI.Page
    {
        
        protected void Page_Load(object sender, EventArgs e)
        {
            
        }
        String q; int row;
        string ConnectionString = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=D:\22StoreDarshanSavjani\22Store\22Store\App_Data\22storedb.mdf;Integrated Security=True";

        protected void singup_Click(object sender, EventArgs e)
        {
            /*try
            {
                SqlConnection con = new SqlConnection(@"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=D:\22StoreDarshanSavjani\22Store\22Store\App_Data\22storedb.mdf;Integrated Security=True");
                con.Open();
                SqlCommand cmd = new SqlCommand("INSERT INTO userregister(FirstName,LastName,EmailAddress,PhoneNumber,Password) VALUES ('" + Firstname.Text + "','" + Lastname.Text + "','" + Email.Text + "','" + Phone.Text + "','"+ Password"')", con);

                cmd.ExecuteNonQuery();
                

            }
            catch (Exception ex)
            {

                Response.Write(ex.Message + " " + q);
            }*/
            try
       {
           SqlConnection Con = new SqlConnection(@"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=D:\22StoreDarshanSavjani\22Store\22Store\App_Data\22storedb.mdf;Integrated Security=True");
           
           Con.Open();
           q = "INSERT INTO userregister(FirstName,LastName,EmailAddress,PhoneNumber,Password) VALUES ('" + Firstname.Text + "','" + Lastname.Text + "','" + Email.Text + "','" + Phone.Text + "','" + Password.Text+"')";
           SqlCommand cmd = new SqlCommand();
           cmd.CommandType = System.Data.CommandType.Text;
           cmd.CommandText = q;
           cmd.Connection = Con;
           cmd.ExecuteNonQuery();
           Response.Redirect("userlogin.aspx");
           

                      }

       catch (Exception ex)
       {
           Response.Write("<center>ERROR:" + ex.Message + "<br>" + q + "</center>");
       }
        }
    }
    }
