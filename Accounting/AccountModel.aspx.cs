using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace NEWDMS.Accounting
{
    public partial class AccountModel : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            var g_IsLoggedIn = Session["Uname"] == null ? false : true;


            DataSet1TableAdapters.SEC_USERS_PERMISSIONTableAdapter PrScreen = new DataSet1TableAdapters.SEC_USERS_PERMISSIONTableAdapter();
            var Allow = PrScreen.GetSEC_USERS_PERMISSION().Where(a => a.USER_ID == int.Parse(HttpContext.Current.Session["UserId"].ToString()) && a.SCREEN_ID == int.Parse(ScreenID.Value) && a.F1 == 1).FirstOrDefault();

            if (Allow == null)
            {
                HttpContext.Current.Response.Redirect("~/AccessDeny.aspx");
            }
            else
            {

            }

            if (!g_IsLoggedIn)
            {
                Response.Redirect("/Login.aspx");
            }
        }
    }
}