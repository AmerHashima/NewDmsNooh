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
    public partial class InsuranceBill : System.Web.UI.Page
    {
        class FunINsurancePrinceBill
        {

            public string inPrice { get; set; }
            public string TREATMENT_ID { get; set; }
            public string TREATMENT_AMOUNT { get; set; }
            public string InsPrice { get; set; }
            public string INSU_PRICE { get; set; }

        }

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        [WebMethod(true)]
        public static void UpdateInsuranceDiscount(int BILLNO, decimal insur_discount, int ApptID, int IDCompany, int COLLECTEDRATE, string TREATMENTID)
        {

            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            try
            {
                conn.Open();

                DateTime myDateTime = DateTime.Now;
                OracleCommand UpdateBranch = new OracleCommand("UPDATE APPOINTMENT SET IP_SEQ='" + IDCompany + "',  IP_REAL_DISCOUNT='" + insur_discount + "',IP_COLLECTED_RATE='" + COLLECTEDRATE + "',IS_INSURANCE='Y',INSURANCE_INCLUDED_DATE= to_date('" + DateTime.Now.ToString("dd/MM/yyyy") + "','DD/MM/YYYY')  WHERE APPT_SEQ = '" + ApptID + "'  ", conn);
                UpdateBranch.Connection = conn;
                UpdateBranch.CommandType = CommandType.Text;
                UpdateBranch.ExecuteNonQuery();

                OracleCommand UpdateAPPOINTMENT_TREAT = new OracleCommand("UPDATE APPOINTMENT_TREAT SET IS_INSURANCE='Y' WHERE APPT_SEQ = '" + ApptID + "'  ", conn);
                UpdateAPPOINTMENT_TREAT.Connection = conn;
                UpdateAPPOINTMENT_TREAT.CommandType = CommandType.Text;
                UpdateAPPOINTMENT_TREAT.ExecuteNonQuery();

                string[] numbers = TREATMENTID.Split(',');
                // string[] Price   = InsPrice.Split(',');
                foreach (var word in numbers)
                {

                    DataSet ds = new DataSet();
                    OracleCommand cmd = new OracleCommand("SELECT * FROM INSURANCE_PROCEDURE_PRICES  WHERE TREATMENT_ID ='" + word + "' AND IP_SEQ='" + IDCompany + "'  ", conn);
                    OracleDataAdapter adap = new OracleDataAdapter(cmd);
                    cmd.Connection = conn; //database connection
                    adap.Fill(ds);

                    string PriceIsur = ds.Tables[0].Rows[0]["INSU_PRICE"].ToString();

                    OracleCommand INSERT = new OracleCommand("UPDATE APPOINTMENT_TREAT SET PRICE='" + PriceIsur + "',PRICE_AFTER_DISCOUNT='" + PriceIsur + "'  WHERE APPT_SEQ = '" + ApptID + "' AND TREATMEANT_ID ='" + word + "'  ", conn);

                    INSERT.Connection = conn;
                    INSERT.CommandType = CommandType.Text;
                    INSERT.ExecuteNonQuery();

                }

                OracleCommand UpdateBILL = new OracleCommand("UPDATE BILL SET INCLUDED='Y' WHERE APPT_SEQ = '" + ApptID + "'  ", conn);
                UpdateBILL.Connection = conn;
                UpdateBILL.CommandType = CommandType.Text;
                UpdateBILL.ExecuteNonQuery();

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



        [WebMethod(true)]
        public static void UpdateInsuranceDiscountKD(int BILLNO, decimal DisKDinsurance, int ApptID, int IDCompany, int COLLECTEDRATE, string TREATMENTID)
        {

            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            try
            {
                conn.Open();

                DateTime myDateTime = DateTime.Now;
                OracleCommand UpdateBranch = new OracleCommand("UPDATE APPOINTMENT SET IP_SEQ='" + IDCompany + "',  IP_REAL_DISCOUNT='" + DisKDinsurance + "',IP_COLLECTED_RATE='" + COLLECTEDRATE + "',IS_INSURANCE='Y',INSURANCE_INCLUDED_DATE= to_date('" + DateTime.Now.ToString("dd/MM/yyyy") + "','DD/MM/YYYY')  WHERE APPT_SEQ = '" + ApptID + "'  ", conn);
                UpdateBranch.Connection = conn;
                UpdateBranch.CommandType = CommandType.Text;
                UpdateBranch.ExecuteNonQuery();

                OracleCommand UpdateAPPOINTMENT_TREAT = new OracleCommand("UPDATE APPOINTMENT_TREAT SET IS_INSURANCE='Y' WHERE APPT_SEQ = '" + ApptID + "'  ", conn);
                UpdateAPPOINTMENT_TREAT.Connection = conn;
                UpdateAPPOINTMENT_TREAT.CommandType = CommandType.Text;
                UpdateAPPOINTMENT_TREAT.ExecuteNonQuery();

                string[] numbers = TREATMENTID.Split(',');
                // string[] Price   = InsPrice.Split(',');
                foreach (var word in numbers)
                {

                    DataSet ds = new DataSet();
                    OracleCommand cmd = new OracleCommand("SELECT * FROM INSURANCE_PROCEDURE_PRICES  WHERE TREATMENT_ID ='" + word + "' AND IP_SEQ='" + IDCompany + "'  ", conn);
                    OracleDataAdapter adap = new OracleDataAdapter(cmd);
                    cmd.Connection = conn; //database connection
                    adap.Fill(ds);

                    string PriceIsur = ds.Tables[0].Rows[0]["INSU_PRICE"].ToString();

                    OracleCommand INSERT = new OracleCommand("UPDATE APPOINTMENT_TREAT SET PRICE='" + PriceIsur + "',PRICE_AFTER_DISCOUNT='" + PriceIsur + "'  WHERE APPT_SEQ = '" + ApptID + "' AND TREATMEANT_ID ='" + word + "'  ", conn);

                    INSERT.Connection = conn;
                    INSERT.CommandType = CommandType.Text;
                    INSERT.ExecuteNonQuery();

                }

                OracleCommand UpdateBILL = new OracleCommand("UPDATE BILL SET INCLUDED='Y' WHERE APPT_SEQ = '" + ApptID + "'  ", conn);
                UpdateBILL.Connection = conn;
                UpdateBILL.CommandType = CommandType.Text;
                UpdateBILL.ExecuteNonQuery();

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



        [WebMethod(true)]
        public static dynamic INsurancePrinceBill(int ApptID)
        {


            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;


            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_INSURANCEPRICEBILL"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("APPT_ID", OracleDbType.Int32).Value = ApptID;
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);

            List<FunINsurancePrinceBill> vp = new List<FunINsurancePrinceBill>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                FunINsurancePrinceBill v = new FunINsurancePrinceBill();

                v.inPrice = dr["inPrice"].ToString();
                vp.Add(v);


            }

            return vp;
        }



        [WebMethod(true)]
        public static dynamic INsurancePrinceBill2(int ApptID)
        {


            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;


            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_INSURANCEPRICEBILL2"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("APPT_ID", OracleDbType.Int32).Value = ApptID;
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);

            List<FunINsurancePrinceBill> vp = new List<FunINsurancePrinceBill>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                FunINsurancePrinceBill v = new FunINsurancePrinceBill();
                v.TREATMENT_ID = dr["TREATMENT_ID"].ToString();
                v.TREATMENT_AMOUNT = dr["TREATMENT_AMOUNT"].ToString();
                v.InsPrice = dr["InsPrice"].ToString();
                vp.Add(v);


            }

            return vp;
        }



        [WebMethod(true)]
        public static dynamic INsurancePrinceBillList(int CompanyID, string TREATMENTID , int ApptID)
        {


            //  string[] numbers = TREATMENTID.Split(',');

            // var numbers = Array.ConvertAll(TREATMENTID.Split(','), int.Parse).ToList();

            //   int[] numbers = TREATMENTID.Split(',').Select(Int32.Parse).ToArray();

            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;


            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand("SELECT SUM(INSU_PRICE * APPOINTMENT_TREAT.TREATMENT_AMOUNT) as INSU_PRICE FROM INSURANCE_PROCEDURE_PRICES LEFT JOIN APPOINTMENT_TREAT ON INSURANCE_PROCEDURE_PRICES.TREATMENT_ID  = APPOINTMENT_TREAT.TREATMEANT_ID  WHERE INSURANCE_PROCEDURE_PRICES.IP_SEQ='" + CompanyID + "' AND TREATMENT_ID in (" + TREATMENTID + ") AND APPOINTMENT_TREAT.APPT_SEQ = '"+ ApptID + "'  ", conn);
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            adap.Fill(ds);

            //  string PriceIsur = ds.Tables[0].Rows[0]["TREATMENT_INSU_PRICE"].ToString();



            //DataSet ds = new DataSet();
            //OracleCommand cmd = new OracleCommand();
            //OracleDataAdapter adap = new OracleDataAdapter(cmd);
            //cmd.Connection = conn; //database connection
            //cmd.CommandText = "SP_INSURANCEPRICEBILLLIST"; //  Stored procedure name
            //cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            //cmd.Parameters.Add("P_IP_SEQ", OracleDbType.Int32).Value = CompanyID;
            ////foreach (var word in numbers)
            ////{
            //    cmd.Parameters.Add("TREATID", OracleDbType.NVarchar2).Value = TREATMENTID;
            ////}
            //cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            //adap.Fill(ds);


            List<FunINsurancePrinceBill> vp = new List<FunINsurancePrinceBill>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                FunINsurancePrinceBill v = new FunINsurancePrinceBill();

                v.INSU_PRICE = dr["INSU_PRICE"].ToString();
                vp.Add(v);


            }

            return vp;
        }


    }
}