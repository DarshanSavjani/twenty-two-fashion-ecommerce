using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.IO;
using System.Reflection.Emit;

namespace _22Store.Admin
{
    public partial class additems : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            {
                SqlConnection con = new SqlConnection("Data Source=(LocalDB)\\MSSQLLocalDB;AttachDbFilename=D:\\22StoreDarshanSavjani\\22Store\\22Store\\App_Data\\22storedb.mdf;Integrated Security=True");
                con.Open();
                string sql = "SELECT * FROM Category";
                SqlDataAdapter Data_Adapter = new SqlDataAdapter(sql, con);

                DataSet ds = new DataSet();

                Data_Adapter.Fill(ds);
                listcategory.DataTextField = ds.Tables[0].Columns["Category"].ToString(); // text field name of table dispalyed in dropdown       
                listcategory.DataValueField = ds.Tables[0].Columns["id"].ToString();
                listcategory.DataSource = ds.Tables[0];
                listcategory.DataBind();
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

                // This code in now not valid anymore
                productimg.SaveAs(Server.MapPath("../Product Img/") + Path.GetFileName(productimg.FileName));

                // This code is working but images is not showing in solution explorer, although image is saving in folder

                //FileUpload1.SaveAs("D:/OneStopEcommerceWebsite/OneStopEcommerceWebsite/OneStopEcommerceWebsite/Admin/ProductImages/"+FileUpload1.FileName);
                string link1 = "../Product Img/" + Path.GetFileName(productimg.FileName);

                // try this logic
                // insted of "ProductImages/" put the whole path of fileupload1.saveus
                //string link1 = "D:/OneStopEcommerceWebsite/OneStopEcommerceWebsite/OneStopEcommerceWebsite/Admin/ProductImages/" + Path.GetFileName(FileUpload1.FileName);

                sql = "INSERT INTO Addproduct(itemname,itemimage,itemprice,itemsdescription,itemcategory,itemsize,itemsmrp,itemsmaterial,itemcolor,itembrand) VALUES('" + productname.Text + "','" + link1 + "','" + productprice.Text + "','"+ productdecription.Text+"','" + listcategory.SelectedItem.Text + "','" + productsize.SelectedItem.Text + "','" + itemmrp.Text + "','"+ productmaterial.Text+"','"+ color.Text + "','"+ brand.Text+ "')";
                SqlCommand cmd = new SqlCommand(sql, con);
                row = (int)cmd.ExecuteNonQuery(); // cast into integer and ExecuteScalar() get single value from database.   
                con.Close(); // connection close 
                if (row > 0)
                {
                    producterror.Visible = true;
                    producterror.Text = " Product Added Successfully";
                    productname.Text = string.Empty;
                    productprice.Text = string.Empty;
                    productdecription.Text = string.Empty;


                }
            }
            catch (Exception ex)
            {
                producterror.Visible = true;
                producterror.Text= ex.Message + sql;
            }

            }
        }
}