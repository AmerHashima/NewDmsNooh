using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace NEWDMS.Billing
{
    public partial class InsuranceCompanies_popup : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }


        [WebMethod(true)]
        public static dynamic GetAllInsCompany()
        {
            DataSet1TableAdapters.INSURANCE_PROCEDURETableAdapter da = new DataSet1TableAdapters.INSURANCE_PROCEDURETableAdapter();

            var status = da.GetAllInsuranceProcedure().Where(a=> a.REAL_INSURANCE == "Y").Select(b => new
            {
                ID = b.IP_SEQ,
                category = b.CATEGORY,
                name_ar = b.IP_COMPANY_NAME_AR,
                name_en = b.IP_COMPANY_NAME,
                needApprove = b.IP_NEED_APPROVE,
                default_discount = b.IP_DEFAULT_DISCOUNT ,
                COLLECTED_RATE = b.IP_COLLECTED_RATE
            });
            return status;
        }


    }
}