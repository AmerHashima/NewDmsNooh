using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace NEWDMS.Manager.reports
{
    public partial class Patientbirthday : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindBranches();
            }
           
        }


        private void BindBranches()
        {
            DataSet1TableAdapters.BRANCHESTableAdapter da = new DataSet1TableAdapters.BRANCHESTableAdapter();


            if (HttpContext.Current.Session["ALLBRANCH"].ToString() == "Y" || HttpContext.Current.Session["DESIGID"].ToString() == "58")
            {
                ddlBranch.DataSource = da.GetAllBranche().Where(a => a.REAL_BRANCH == "Y");
                ddlBranch.DataTextField = "BRANCH_NAME";
                ddlBranch.DataValueField = "BRANCH_NO";
                ddlBranch.DataBind();
                ddlBranch.Items.Insert(0, new ListItem("All Branch", "-1"));
            }
            else
            {
                ddlBranch.DataSource = da.GetAllBranche().Where(a => a.REAL_BRANCH == "Y" && a.BRANCH_NO == int.Parse(HttpContext.Current.Session["UserBranch"].ToString()));
                ddlBranch.DataTextField = "BRANCH_NAME";
                ddlBranch.DataValueField = "BRANCH_NO";
                ddlBranch.DataBind();
            }



        }


    }
}