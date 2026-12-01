using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace NEWDMS.Billing
{
    public partial class insuranceCompanyCashier : System.Web.UI.Page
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

            DataSet1TableAdapters.COMP_OFFERS_DETAILSTableAdapter daDetails = new DataSet1TableAdapters.COMP_OFFERS_DETAILSTableAdapter();
            DataSet1TableAdapters.COMP_OFFERSTableAdapter da = new DataSet1TableAdapters.COMP_OFFERSTableAdapter();

            var InsuranceProcedure = from b in daDetails.GetAllCompOfferDetails().ToList()
                                     select new
                                     {
                                         ID = b.COMP_ID,
                                         name_ar = da.GetAllInsuCompanies().Where(a=> a.COMP_ID == b.COMP_ID).FirstOrDefault().COMP_NAME_A,
                                         CREATEDBY = b.OFFER_START_DATE.ToString("dd/MM/yyyy"),
                                         CREATEDDATE = b.OFFER_END_DATE.ToString("dd/MM/yyyy"),
                                         OFFER_DESC = b.OFFER_DESC

                                     };
            allGridView.DataSource = InsuranceProcedure.ToList();
            allGridView.DataBind();
            if (allGridView.Rows.Count > 0)
                allGridView.HeaderRow.TableSection = TableRowSection.TableHeader;

        }


    }
}