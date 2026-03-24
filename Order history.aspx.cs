using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace _22Store.Admin
{
    public partial class Order_history : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            /*if (!Page.IsPostBack)
            {
                DLbind();
            }
            {
            
            }*/
        }
       /*protected void DLbind()
        {
            string sql = "";
            SqlConnection con = new SqlConnection("Data Source=(LocalDB)\\MSSQLLocalDB;AttachDbFilename=D:\\22StoreDarshanSavjani\\22Store\\22Store\\App_Data\\22storedb.mdf;Integrated Security=True");
            con.Open(); // connection open  
                        // sql query  
            sql = "select * from Orderhistory";
            SqlCommand cmd = new SqlCommand(sql, con);
            var count1 = cmd.ExecuteScalar();
            lbc.Text = count1.ToString();
            SqlDataReader reader = cmd.ExecuteReader();
            reader.Read();
            if (reader.HasRows)
            {
                DataList1.DataSource = reader;
                DataList1.DataBind();

            }
            //Label3.Text += reader["password"].ToString();
            con.Close(); // connection close  
        }

        string sql = "";
        protected void DataList1_ItemCommand(object source, DataListCommandEventArgs e)
        {
            if (e.CommandName == "Delete")
            {
                try
                {
                    SqlConnection con = new SqlConnection("Data Source=(LocalDB)\\MSSQLLocalDB;AttachDbFilename=D:\\22StoreDarshanSavjani\\22Store\\22Store\\App_Data\\22storedb.mdf;Integrated Security=True ");
                    con.Open();
                    sql = "DELETE FROM orderhistorytable WHERE id=" + e.CommandArgument.ToString();
                    SqlCommand cmd = new SqlCommand(sql, con);
                    cmd.ExecuteNonQuery();
                    con.Close();
                    Response.Redirect("userlist.aspx");
                }
                catch (Exception ex)
                {
                    Response.Write(ex.Message + "" + sql);
                }
            }
        }*/
    }


}