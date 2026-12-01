using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace NEWDMS
{
    public partial class Site1 : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Logout_Click(object sender, EventArgs e)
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