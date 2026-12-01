using System;
using System.Linq;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Data;
using Oracle.ManagedDataAccess.Client;
using System.Web.Services;
using System.Collections.Generic;

namespace NEWDMS.UserControls
{
    public partial class TPlanCtrl : System.Web.UI.UserControl
    {
        ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
        DataSet1TableAdapters.QueriesTableAdapter Qu = new DataSet1TableAdapters.QueriesTableAdapter();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Bind();
            }
            if (allGridView.Rows.Count > 0)
                allGridView.HeaderRow.TableSection = TableRowSection.TableHeader;
        }


        void Bind()
        {

            DataSet1TableAdapters.TREATMENTSTableAdapter da = new DataSet1TableAdapters.TREATMENTSTableAdapter();
            var branchesites = from b in da.GetAllTreatment().Where(a => a.ACTIVE == "Y").ToList()
                               select new
                               {
                                   ID = b.TREATMENT_ID,
                                   Code = b.TREATMENT_CODE,
                                   name_en = b.TREATMENT_DESC_ENG,
                                   price = b.TREATMENT_PRICE,
                                   LapOperationName = b.LAB_OPERATION_ID == "" ? "" : Qu.GetLabTreatment(decimal.Parse(b.LAB_OPERATION_ID)),
                                   LapOperationPrice = b.LAB_OPERATION_ID == "" ? "0" : Qu.GetLabTreatmentPrice(decimal.Parse(b.LAB_OPERATION_ID)).ToString(),
                                   LabID = b.LAB_OPERATION_ID != "" ? b.LAB_OPERATION_ID : "-1",

                               };
            allGridView.DataSource = branchesites.ToList();
            allGridView.DataBind();

            if (allGridView.Rows.Count > 0)
                allGridView.HeaderRow.TableSection = TableRowSection.TableHeader;

        }

    }
}