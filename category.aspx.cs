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
	public partial class Contact : System.Web.UI.Page
	{
		protected void Page_Load(object sender, EventArgs e)
		{
            if (!Page.IsPostBack)
            {
                SqlConnection con = new SqlConnection(@"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=D:\22StoreDarshanSavjani\22Store\22Store\App_Data\22storedb.mdf;Integrated Security=True;Connect Timeout=30");
                con.Open();
                string sql = "SELECT * FROM Category";
                SqlDataAdapter Data_Adapter = new SqlDataAdapter(sql, con);

                DataSet ds = new DataSet();

                Data_Adapter.Fill(ds);
                categorylist.DataTextField = ds.Tables[0].Columns["Category"].ToString(); // text field name of table dispalyed in dropdown       
                categorylist.DataValueField = ds.Tables[0].Columns["id"].ToString();
                categorylist.DataSource = ds.Tables[0];
                categorylist.DataBind();
                con.Close();

            }
        }

        String sql = "";
        int row;
        protected void btnadd_Click(object sender, EventArgs e)
        {

            try
            {
                SqlConnection con = new SqlConnection("Data Source=(LocalDB)\\MSSQLLocalDB;AttachDbFilename=D:\\22StoreDarshanSavjani\\22Store\\22Store\\App_Data\\22storedb.mdf;Integrated Security=True");
                con.Open();
                sql = "INSERT INTO Category(Category) VALUES('" + category.Text + "')";
                SqlCommand cmd = new SqlCommand(sql, con);
                row = (int)cmd.ExecuteNonQuery();
                con.Close();
                if (row > 0)
                {
                    category.Text = String.Empty;
                    error.Visible = true;
                    Response.Redirect("Category.aspx");
                }
                else
                {
                    error.Visible = true;
                    error.Text = "Something Error please Try After Sometime";
                }

            }
            catch (Exception ex)
            {
                error.Visible = true;
                error.ForeColor = System.Drawing.Color.Red;
                error.Text = ex.Message + " " + sql;
            }

            /* first code 
            /*try
            {
                SqlConnection con = new SqlConnection(@"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=D:\22StoreDarshanSavjani\22Store\22Store\App_Data\22storedb.mdf;Integrated Security=True")
                {

                };
                con.Open();
                sql = "INSERT INTO Category(Category) VALUES('" + category.Text + "')";
                SqlCommand cmd = new SqlCommand(sql, con);
                row = (int)cmd.ExecuteNonQuery();
                con.Close();
                if (row > 0)
                {
                    category.Text = String.Empty;
                    error.Visible = true;
                    Response.Redirect("Category.aspx");
                }
                else
                {
                    error.Visible = true;
                    error.Text = "Something Error please Try After Sometime";
                }

            }

            catch (Exception ex)
            {
                error.Visible = true;
                error.ForeColor = System.Drawing.Color.Red;
                error.Text = ex.Message + " " + sql;
            }*/
        }

        protected void btnremove_Click(object sender, EventArgs e)
        {
            try
            {
                SqlConnection con = new SqlConnection(@"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=D:\22StoreDarshanSavjani\22Store\22Store\App_Data\22storedb.mdf;Integrated Security=True");
                con.Open();
                sql = "DELETE Category where Category='" + categorylist.SelectedItem.Text + "'";
                SqlCommand cmd = new SqlCommand(sql, con);
                row = (int)cmd.ExecuteNonQuery(); // cast into integer and ExecuteScalar() get single value from database.   
                con.Close(); // connection close  
                if (row > 0)
                {
                    error1.Visible = true;
                    Response.Redirect("Category.aspx");
                }


            }
            catch (Exception ex)
            {

                Response.Write("Opss !" + ex.Message + "<br>" + sql);
            }
        }
    }


    }

    
