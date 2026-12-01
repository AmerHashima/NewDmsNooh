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

namespace NEWDMS.Accounting
{

    public class Funsearchtxts
    {
        public string id { get; set; }
        public string fileNo { get; set; }
        public string name_en { get; set; }
        public string name_ar { get; set; }
        public string mobile { get; set; }
        public string civil { get; set; }


    }

    public class TSFunPPOINTMENT_TREAT
    {
        public string ID { get; set; }
        public string APPT { get; set; }
        public string DATE_SR { get; set; }
        public string S_RENDERED { get; set; }
        public string CODE_NO { get; set; }
        public string DOCTORS { get; set; }
        public string CASHIER { get; set; }
        public string INVOICE_NO { get; set; }
        public string PAID { get; set; }
        public string BALANCE { get; set; }
        public string DIAGNOSIS { get; set; }
        public string IMPLANT { get; set; }
    }
    public partial class A_Service_Rendered : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }


        [WebMethod(true)]
        public static void FunServiceRendered(int appID, int PatientID, string SRE, string CodeNo, string DocID, string CashierID, string InvNo, string PaidAmt, string BalanceAmt, string Diag, string IMP)
        {
            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;


            try
            {

                conn.Open();

                OracleCommand INSERTAppt = new OracleCommand("INSERT INTO TREATMENT_PLAN_SRENDERED (TP_SEQ,PF_SEQ,DATE_SR,S_RENDERED,CODE_NO,INVOICE_NO,PAID,BALANCE,DOCTORS,CASHIER,DIAGNOSIS,IMPLANT_TYPE) VALUES ('" + appID + "','" + PatientID + "',to_date('" + DateTime.Now.ToString("dd/MM/yyyy") + "','DD/MM/YYYY') ,'" + SRE + "','" + CodeNo + "','" + InvNo + "','" + PaidAmt + "','" + BalanceAmt + "','" + DocID + "' ,'" + CashierID + "','" + Diag + "','" + IMP + "')");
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


        [WebMethod(true)]
        public static dynamic TSLoadTreatments(int PatientID)
        {
            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;


            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_SERVICE_RENDERD"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("P_PATIENT_ID", OracleDbType.Int32).Value = PatientID;
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);

            List<TSFunPPOINTMENT_TREAT> vp = new List<TSFunPPOINTMENT_TREAT>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                TSFunPPOINTMENT_TREAT v = new TSFunPPOINTMENT_TREAT();
                v.ID = dr["ID"].ToString();
                v.APPT = dr["APPT"].ToString();
                v.DATE_SR = Convert.ToDateTime(dr["DATE_SR"]).ToString("dd/MM/yyyy");
                v.S_RENDERED = dr["S_RENDERED"].ToString();
                v.CODE_NO = dr["CODE_NO"].ToString();
                v.DOCTORS = dr["DOCTORS"].ToString();
                v.CASHIER = dr["CASHIER"].ToString();
                v.INVOICE_NO = dr["INVOICE_NO"].ToString();
                v.PAID = dr["PAID"].ToString();
                v.BALANCE = dr["BALANCE"].ToString();
                v.DIAGNOSIS = dr["DIAGNOSIS"].ToString();
                v.IMPLANT = dr["IMPLANT_TYPE"].ToString();
                vp.Add(v);
            }



            return vp;


        }


        [WebMethod(true)]
        public static void RemoveTreatment(int ID)
        {

            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            try
            {
                conn.Open();
                DateTime myDateTime = DateTime.Now;
                OracleCommand UpdateBranch = new OracleCommand("DELETE FROM TREATMENT_PLAN_SRENDERED  WHERE ID = '" + ID + "' ", conn);
                UpdateBranch.Connection = conn;
                UpdateBranch.CommandType = CommandType.Text;
                UpdateBranch.ExecuteNonQuery();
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
        public static void FunEditServiceRendered(string DateRS, int ID, string SRE, string CodeNo, string InvNo, string PaidAmt, string BalanceAmt, string CashierID, string Diag, string IMP)
        {
            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            try
            {

                conn.Open();
                DateTime myDateTime = DateTime.Now;
                OracleCommand UpdateBranch = new OracleCommand("UPDATE TREATMENT_PLAN_SRENDERED SET DATE_SR = to_date('" + DateRS + "', 'DD/MM/YYYY HH:MI AM'), S_RENDERED = '" + SRE + "',CODE_NO = '" + CodeNo + "',INVOICE_NO = '" + InvNo + "',PAID = '" + PaidAmt + "',BALANCE='" + BalanceAmt + "',CASHIER = '" + CashierID + "',DIAGNOSIS='" + Diag + "',IMPLANT_TYPE='" + IMP + "'      WHERE ID = '" + ID + "'  ", conn);
                UpdateBranch.Connection = conn;
                UpdateBranch.CommandType = CommandType.Text;
                UpdateBranch.ExecuteNonQuery();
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
        public static dynamic GetpatientsName(int fileNo)
        {


            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;


            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_SearchPatientFileNo"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("P_fileNo", OracleDbType.Int32).Value = fileNo;
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);


            List<Funsearchtxts> vp = new List<Funsearchtxts>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                Funsearchtxts v = new Funsearchtxts();
                v.id = dr["PF_SEQ"].ToString();
                v.fileNo = dr["FILE_NO"].ToString();
                v.name_en = dr["NAME"].ToString();
                v.name_ar = dr["NAME_AR"].ToString();
                v.mobile = dr["PATIENT_MOBILE"].ToString();
                v.civil = dr["CIVIL_ID"].ToString();
                vp.Add(v);

            }

            return vp;


        }
    }
}