using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Web.Services;
using System.Web.UI.WebControls;

namespace NEWDMS.Admin
{
    public partial class PriceProcedure : System.Web.UI.Page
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
        ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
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





        private void Bind()
        {

            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;
          
            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_InsurancePrice"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("P_IP_SEQ", OracleDbType.Int32).Value = int.Parse(Request.QueryString["ID"]);
            cmd.Parameters.Add("CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;

            adap.Fill(ds);


            allGridView.DataSource = ds;
            allGridView.DataBind();
            if (allGridView.Rows.Count > 0)
                allGridView.HeaderRow.TableSection = TableRowSection.TableHeader;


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
            OracleDataAdapter daa = new OracleDataAdapter("SELECT * FROM INSURANCE_PROCEDURE  WHERE  CATEGORY = '"+ CatID + "' ", conn);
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



       

        protected void Update_Click(object sender, EventArgs e)
        {



            try
            {
                ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
                OracleConnection conn = new OracleConnection();
                conn.ConnectionString = connectionStringSettings.ConnectionString;
                conn.Open();



                foreach (GridViewRow gvRow in allGridView.Rows)
                {

                    TextBox txtNewPrice = gvRow.Cells[3].FindControl("INSU_PRICE") as TextBox;

                    OracleCommand UPDATE = new OracleCommand("UPDATE INSURANCE_PROCEDURE_PRICES SET  INSU_PRICE = '" + decimal.Parse(txtNewPrice.Text) + "' where  IP_SEQ  IN ("+ CatALL.Value+")  AND TREATMENT_ID = '" + gvRow.Cells[0].Text + "' ");
                    UPDATE.Connection = conn;
                    UPDATE.CommandType = CommandType.Text;
                    UPDATE.ExecuteNonQuery();
                    WebHelper.ShowMSG(this, "تم الحفظ بنجاح", "Data Successfully", 1);
                }


            }
            catch (Exception ex)
            {
                // WebHelper.ShowMSG(this, "sssssss", "sssssss", 2);
            }
            finally
            {
                // conn.Close();
            }



        }
    }
}