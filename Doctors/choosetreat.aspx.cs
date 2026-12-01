using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace NEWDMS.Doctors
{
    public partial class choosetreat : System.Web.UI.Page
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
                                   LabID = b.LAB_OPERATION_ID != "" ? b.LAB_OPERATION_ID : "-1",

                               };
            allGridView.DataSource = branchesites.ToList();
            allGridView.DataBind();

            if (allGridView.Rows.Count > 0)
                allGridView.HeaderRow.TableSection = TableRowSection.TableHeader;

        }



        [WebMethod(true)]
        public static void AddTreatmentFav(int TreatID)
        {
            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            try
            {

                conn.Open();
                OracleCommand INSERTAppt = new OracleCommand("INSERT INTO DOC_FAV_TREATMENTS (USER_ID,TREATMENT_ID) VALUES ('" + HttpContext.Current.Session["Uname"].ToString() + "','"+ TreatID + "' )");
                INSERTAppt.Connection = conn;
                INSERTAppt.CommandType = CommandType.Text;
                INSERTAppt.ExecuteNonQuery();

            }
            catch (System.Data.ConstraintException ex)
            {
                Console.WriteLine("Exception of type {0} occurred.", ex.GetType());
            }
            finally
            {
                conn.Close();
            }
        }



    }
}