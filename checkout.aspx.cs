using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Reflection.Emit;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Security.Policy;

namespace _22Store.User
{
    public partial class checkout1 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            String sql = "";

            if (!Page.IsPostBack)
            {


                if (Session["Name"] == null)
                {
                    Response.Redirect("../Forms/RegisterPage.aspx");
                }

                DLbind();
                displaytotal();
                DisplayItem();

                try
                {
                    SqlConnection con = new SqlConnection("Data Source = (LocalDB)\\MSSQLLocalDB; AttachDbFilename = D:\\22StoreDarshanSavjani\\22Store\\22Store\\App_Data\\22storedb.mdf; Integrated Security = True");
                    con.Open();
                    sql = "select * from userregister where FirstName='" + Session["Name"].ToString() + "'";
                    SqlCommand cmd = new SqlCommand(sql, con);
                    SqlDataReader rdr = cmd.ExecuteReader();
                    if (rdr.Read())
                    {

                        TextBox1.Text = rdr["FirstName"].ToString();
                        TextBox2.Text = rdr["LastName"].ToString();
                        TextBox9.Text = rdr["PhoneNumber"].ToString();
                        TextBox10.Text = rdr["EmailAddress"].ToString();

                      
                    }

                    con.Close();
                }
                catch (Exception ex)
                {
                    Response.Write(ex.Message + "" + sql);
                }
            }
        }
        protected void DLbind()
        {
            String sql = "";
            SqlConnection con = new SqlConnection("Data Source = (LocalDB)\\MSSQLLocalDB; AttachDbFilename = D:\\22StoreDarshanSavjani\\22Store\\22Store\\App_Data\\22storedb.mdf; Integrated Security = True");
            con.Open(); // connection open  
                        // sql query  
            String email = Session["Name"].ToString();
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
            String query = "SELECT SUM(ProductPrice) FROM CartTable WHERE UserName='" + Session["Name"].ToString() + "'";
            SqlCommand cmd = new SqlCommand(query, con);
            SqlDataAdapter dAdapter = new SqlDataAdapter(query, con);
            DataTable source = new DataTable();
            dAdapter.Fill(source);
            Label4.Text = cmd.ExecuteScalar().ToString();
            //Session["price"] = Label5.Text;
            Label5.Text = Label4.Text;
        }
        private void DisplayItem()
        {
            SqlConnection con = new SqlConnection("Data Source = (LocalDB)\\MSSQLLocalDB; AttachDbFilename = D:\\22StoreDarshanSavjani\\22Store\\22Store\\App_Data\\22storedb.mdf; Integrated Security = True");

            con.Open();
            String query = "SELECT * FROM CartTable WHERE ProductName='" + Session["Name"].ToString() + "'";
            SqlCommand cmd = new SqlCommand(query, con);
            SqlDataAdapter dAdapter = new SqlDataAdapter(query, con);
            DataTable source = new DataTable();
            dAdapter.Fill(source);
            cmd.ExecuteNonQuery().ToString();
        }
        String sql = "";

        public string PaymentMode { get; private set; }

        protected void Button1_Click(object sender, EventArgs e)
        {
            if (TextBox4.Text == String.Empty && TextBox5.Text == String.Empty && TextBox6.Text == String.Empty && TextBox7.Text == String.Empty && TextBox8.Text == String.Empty)
            {
                Label4.Visible = false;
                Button2.Visible = false;
                Button3.Visible = false;
            }


            else
            {
                Label4.Visible = true;
                Button2.Visible = true;
                Button3.Visible = true;
            }
                try

            {
                String date = DateTime.Now.Date.ToString();
                String Month = DateTime.Now.Month.ToString();
                String Year = DateTime.Now.Year.ToString();

                SqlConnection con = new SqlConnection("Data Source = (LocalDB)\\MSSQLLocalDB; AttachDbFilename = D:\\22StoreDarshanSavjani\\22Store\\22Store\\App_Data\\22storedb.mdf; Integrated Security = True");
                con.Open();
                // seperation
                //   string PaymentMode = "Cash On Delivery";    
                //   sql = "INSERT INTO OrderHistoryTable(UserName,UserEmail,Address,MobileNumber,ProductPrice,PaymentMode,OrderDate) VALUES('" + TextBox1.Text + "','" + Session["email"].ToString() +"','" + TextBox4.Text + TextBox5.Text + "','" + TextBox9.Text + "','" + Session["price"].ToString() +"','"+PaymentMode+"','"+DateTime.Now+"') ";
                //   SqlCommand cmd = new SqlCommand(sql, con);
                //   cmd.ExecuteNonQuery();
                //   con.Close();
                sql = "INSERT INTO OrderHistoryTable(firstname,UserEmail,Address,MobileNumber,OrderDate) VALUES('" + TextBox1.Text + "','" + TextBox10.Text + "','" + TextBox4.Text + "','" + TextBox9.Text + "','" + DateTime.Now + "') ";

                SqlCommand cmd = new SqlCommand(sql, con);
                cmd.ExecuteNonQuery();
                con.Close();




            }

            catch (Exception ex)
            {
                Response.Write(ex.Message + "" + sql);
            }
        }

        protected void Button3_Click(object sender, EventArgs e)
        {
            Response.Redirect("Invoice.aspx");
        }
    }
}