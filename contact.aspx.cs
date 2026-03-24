using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Drawing.Drawing2D;
using System.Drawing;
using System.Linq;
using System.Security.Policy;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace _22Store.User
{
    public partial class contact1 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {


        }

        String sql = "";
        int row;


        protected void Button1_Click1(object sender, EventArgs e)
        {
            try
            {
                SqlConnection con = new SqlConnection("Data Source = (LocalDB)\\MSSQLLocalDB; AttachDbFilename = D:\\22StoreDarshanSavjani\\22Store\\22Store\\App_Data\\22storedb.mdf; Integrated Security = True");
                con.Open();
                // sql = "INSERT INTO FeedbackTable(UserName,UserEmail,Feedback) VALUES('"+TextBox1.Text+"','"+TextBox2.Text+"','"+TextBox3.Text+"')";
                sql = "INSERT INTO feedback (fullname,email,feedback) VALUES ('" + name.Text + "','" + email.Text + "','" + feedback.Text + "')";
                SqlCommand cmd = new SqlCommand(sql, con);
                row = (int)cmd.ExecuteNonQuery();
                if (row > 0)
                {
                    name.Text = "";
                    email.Text = "";
                    feedback.Text = "";
                    lb1.ForeColor = System.Drawing.Color.Blue;
                    lb1.Visible = true;


                }
                else
                {

                }
                con.Close();

            }
            catch (Exception ex)
            {
                Response.Write(ex.Message + " " + sql);
            }
        }
    }
}
