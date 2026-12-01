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

namespace NEWDMS.Billing
{
    public partial class Recharges_cashire : System.Web.UI.Page
    {
        public class FunAdvancebypatient
        {
            public string ACCOUNT_BASE { get; set; }
            public string ACCOUNT_CONSUMED { get; set; }
            public string ACCOUNT_BALANCE { get; set; }
            public string ACCOUNT_CREATION_DATE { get; set; }
            public string PAID_DONE { get; set; }
            public string ACCOUNT_No { get; set; }

        }
        protected void Page_Load(object sender, EventArgs e)
        {

        }




        [WebMethod(true)]
        public static dynamic Advancebypatient(int fileNo)
        {


            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_Advancebypatient"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("P_PATIENT_ID", OracleDbType.Int32).Value = fileNo;
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);

            List<FunAdvancebypatient> vp = new List<FunAdvancebypatient>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                FunAdvancebypatient v = new FunAdvancebypatient();
                v.ACCOUNT_BASE = dr["ACCOUNT_BASE"].ToString();
                v.ACCOUNT_No = dr["PAA_SEQ"].ToString();
                vp.Add(v);

            }

            return vp;


        }





        [WebMethod(true)]
        public static void InsertRechargecashier(int FileNo, decimal AccountValue, decimal RechargeAmount, int ACCOUNTNo , decimal LastBalance ,int branchID)
        {
            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;


            try
            {

                conn.Open();
                DateTime myDateTime = DateTime.Now;
                string s = myDateTime.ToString("MM/dd/yyyy hh:mm:ss tt");
                DataSet1TableAdapters.QueriesTableAdapter Qu = new DataSet1TableAdapters.QueriesTableAdapter();
                var RechargeNo = Qu.getMaxRechargeNo().ToString();

                OracleCommand INSERTAppt = new OracleCommand("INSERT INTO PATIENT_ADVANCE_ACCOUNT_RECH (PAAR_SEQ,PF_SEQ,ACCOUNT_BASE,LAST__BALANCNCE,RECHARGE_VALUE,CREATION_DATE,CREATED_BY,BRANCH_NO,PAA_SEQ) VALUES ('" +
                    RechargeNo + "','" + FileNo + "','" + AccountValue + "','" + LastBalance + "','"+ RechargeAmount + "',to_date('" + s + "', 'MM/DD/YYYY hh:mi:ss am'),'" + HttpContext.Current.Session["NAME_Emp"].ToString() + "','" + branchID + "','"+ ACCOUNTNo + "')");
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