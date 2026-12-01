using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace NEWDMS.Doctors
{
    public partial class declarations : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }



        [WebMethod(true)]
        public static dynamic GetDocumentsList()
        {

            DataSet1TableAdapters.DOCUMENTSTableAdapter da = new DataSet1TableAdapters.DOCUMENTSTableAdapter();
            var branchesites = from b in da.GetDocument().Where(a => a.CAT == "EKR").ToList()
                               select new
                               {
                                   
                                   name_en = b.DOC_DESC_AR,
                                   Path = b.DOC_FILE_NAME
                                
                               };
           
            return branchesites;


        }
    }
}