using System;
using System.Configuration;
using System.Web.UI.WebControls;
using System.Data;
using System.Linq;
using System.Web.Services;
using Oracle.ManagedDataAccess.Client;
using System.Collections.Generic;

namespace NEWDMS.Admin
{
    public class FunPriceProcedure
    {
        public string ID { get; set; }
        public string TREATMENTID { get; set; }
        public string TREATMENTNameEn { get; set; }
        public string TREATMENTNameAr { get; set; }
        public string INSUPRICE { get; set; }
        public string TCODE { get; set; }
        public string CAT { get; set; }


    }
    public partial class Treatmentspopup : System.Web.UI.Page
    {


        ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
        DataSet1TableAdapters.QueriesTableAdapter Qu = new DataSet1TableAdapters.QueriesTableAdapter();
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






        [WebMethod(true)]
        public static dynamic InfoInsurComp(int id)
        {
            DataSet1TableAdapters.INSURANCE_PROCEDURETableAdapter da = new DataSet1TableAdapters.INSURANCE_PROCEDURETableAdapter();

            var resultBills = da.GetAllInsuranceProcedure().Where(z => z.IP_SEQ == id).Select(p => new
            {
                CATEGORY = p.CATEGORY,
                name_en = p.IP_COMPANY_NAME,
                name_ar = p.IP_COMPANY_NAME_AR,

            });
            return resultBills;


        }



        [WebMethod(true)]
        public static dynamic BringCompID(string CatID)
        {

            DataSet1TableAdapters.INSURANCE_PROCEDURETableAdapter da = new DataSet1TableAdapters.INSURANCE_PROCEDURETableAdapter();

            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;
            conn.Open();
            DataSet dsa = new DataSet();
            OracleDataAdapter daa = new OracleDataAdapter("SELECT * FROM INSURANCE_PROCEDURE  WHERE  CATEGORY = '" + CatID + "' ", conn);
            daa.Fill(dsa);


            List<FunPriceProcedure> vp = new List<FunPriceProcedure>();

            foreach (DataRow dr in dsa.Tables[0].Rows)
            {
                FunPriceProcedure v = new FunPriceProcedure();
                v.ID = dr["IP_SEQ"].ToString();
                vp.Add(v);

            }
            return vp;


        }


        private void Bind()
        {

            DataSet1TableAdapters.TREATMENTSTableAdapter da = new DataSet1TableAdapters.TREATMENTSTableAdapter();


            var branchesites = from b in da.GetAllTreatment().ToList()
                               select new
                               {
                                   ID = b.TREATMENT_ID,
                                   CodeNo = b.TREATMENT_CODE,
                                   Cat = b.CAT_ID == "" ? "" : Qu.GetCatTreatment(decimal.Parse(b.CAT_ID)),
                                   EnName = b.TREATMENT_DESC_ENG,
                                   ArName = b.TREATMENT_DESC_ARB,
                                   Price = b.TREATMENT_PRICE,
                                   InsuPrice = b.TREATMENT_INSU_PRICE,
                                   IS_ACTIVE = b.ACTIVE == "Y" ? "Active" : "Non Active"
                               };
            allGridView.DataSource = branchesites.ToList();
            allGridView.DataBind();

            if (allGridView.Rows.Count > 0)
                allGridView.HeaderRow.TableSection = TableRowSection.TableHeader;
        }




        [WebMethod(true)]
        public static void AddTreatmenttoInsurance(int TreatID ,int CodeNo, int InsuPrice,string CatALL)
        {

            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            try
            {
                conn.Open();

                string[] numbers = CatALL.Split(',');
                foreach (var word in numbers)
                {
                    OracleCommand INSERT = new OracleCommand("INSERT INTO INSURANCE_PROCEDURE_PRICES (IP_SEQ,TREATMENT_ID,INSU_PRICE,TCODE) VALUES ('"
                        + word + "','"
                        + TreatID + "','"
                        + InsuPrice + "','"
                        + CodeNo + "' )");

                    INSERT.Connection = conn;
                    INSERT.CommandType = CommandType.Text;
                    INSERT.ExecuteNonQuery();
                   
                }
                


               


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