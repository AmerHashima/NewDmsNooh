using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace NEWDMS
{
    public partial class _default : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            var g_IsLoggedIn = Session["Uname"] == null ? false : true;

            if (!g_IsLoggedIn)
            {
                Response.Redirect("/Login.aspx");
            }
        }

        
        protected void Logout_Click2_Click(object sender, EventArgs e)
        {
            Session["UserId"] = null;
            Session.Clear();
            Session.RemoveAll();
            Session.Abandon();
            HttpContext.Current.Request.Cookies.Clear();
            Response.Redirect("~/Login.aspx");
        }
    }
}