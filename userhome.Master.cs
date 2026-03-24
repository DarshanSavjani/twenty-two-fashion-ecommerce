using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace _22Store.User
{
    public partial class userhome : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
             if (Request.Url.AbsoluteUri.ToString().Contains("index.aspx"))
            {
                //load the control
                Control sliderimage = (Control)Page.LoadControl("sliderimage.ascx");
                img.Controls.Add(sliderimage);
                Label1.Text = Session["Name"].ToString();
            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            Session["Name"] = "";
            Response.Redirect("UserRegister.aspx");

        }

        protected void imgbutton_Click(object sender, ImageClickEventArgs e)
        {
           
            
        }
    }
}