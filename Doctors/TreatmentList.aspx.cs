using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace NEWDMS.Doctors
{
    public partial class TreatmentList : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            var g_IsLoggedIn = Session["Uname"] == null ? false : true;

            if (!g_IsLoggedIn)
            {
                Response.Redirect("/Login.aspx", true);
            }

            if (!IsPostBack)
            {
                
                Bind();
               
            }
        }


        private void Bind()
        {

            DataSet1TableAdapters.TREATMENTSTableAdapter da = new DataSet1TableAdapters.TREATMENTSTableAdapter();

            var branchesites = from b in da.GetAllTreatment().ToList().Where(a=> a.ACTIVE == "Y")
                               select new
                               {
                                   ID = b.TREATMENT_ID,
                                   CodeNo = b.TREATMENT_CODE,
                                   EnName = b.TREATMENT_DESC_ENG,
                                   ArName = b.TREATMENT_DESC_ARB,
                                   Price = b.TREATMENT_PRICE,
                                   InsuPrice = b.TREATMENT_INSU_PRICE,
                                  
                               };
            allGridView.DataSource = branchesites.ToList();
            allGridView.DataBind();

            if (allGridView.Rows.Count > 0)
                allGridView.HeaderRow.TableSection = TableRowSection.TableHeader;
        }
    }
}