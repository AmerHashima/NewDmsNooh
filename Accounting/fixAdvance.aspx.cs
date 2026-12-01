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
    public partial class fixAdvance : System.Web.UI.Page
    {
        public class Funsearchtxts
        {
            public string id { get; set; }
            public string fileNo { get; set; }
            public string name_en { get; set; }
           
        }
        public class FunAdvancebypatient
        {
            public string ACCOUNT_BASE { get; set; }
            public string ACCOUNT_CONSUMED { get; set; }
            public string ACCOUNT_BALANCE { get; set; }
            public string ACCOUNT_CREATION_DATE { get; set; }
            public string PAID_DONE { get; set; }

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
                v.ACCOUNT_CONSUMED = dr["ACCOUNT_CONSUMED"].ToString();
                v.ACCOUNT_BALANCE = dr["ACCOUNT_BALANCE"].ToString();
                v.ACCOUNT_CREATION_DATE = dr["ACCOUNT_CREATION_DATE"].ToString();
                v.PAID_DONE = dr["PAID_DONE"].ToString();
                vp.Add(v);

            }

            return vp;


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
                vp.Add(v);

            }

            return vp;
            

        }


        [WebMethod(true)]
        public static void SaveUpdate(int PFile, decimal Amount)
        {

            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            try
            {
                conn.Open();


                OracleCommand UpdateAccount = new OracleCommand("UPDATE PATIENT_ADVANCE_ACCOUNT SET ACCOUNT_BALANCE='" + Amount + "' , ACCOUNT_UPDATED_BY='"+ HttpContext.Current.Session["NAME_Emp"].ToString() + "'  WHERE PF_SEQ = '" + PFile + "'  ", conn);
                UpdateAccount.Connection = conn;
                UpdateAccount.CommandType = CommandType.Text;
                UpdateAccount.ExecuteNonQuery();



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