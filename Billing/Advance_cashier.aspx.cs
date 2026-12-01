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

    public partial class Advance_cashier : System.Web.UI.Page
    {
        public class Funsearchtxts
        {
            public string id { get; set; }
            public string fileNo { get; set; }
            public string name_en { get; set; }
            public string name_ar { get; set; }
            public string mobile { get; set; }
            public string civil { get; set; }

            public string num { get; set; }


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


        public class BranchNamess
        {
            public string BranchNameTop;
            public string IDs;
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

            //var CivilIDEx = ds.Tables[0].Rows[0]["BRANCH_NO"].ToString();

            //BranchNamess objEmployee = new BranchNamess();
            //objEmployee.BranchNameTop = ds.Tables[0].Rows[0]["BrancName"].ToString();
            //objEmployee.IDs = "1";

            //if (CivilIDEx != HttpContext.Current.Session["UserBranch"].ToString())
            //{
            //    return objEmployee;
            //}
            //else
            //{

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
           // }

        }


        [WebMethod(true)]
        public static dynamic CheckAdvanceExisit(int fileNo)
        {


            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_CheckAdvanceExisit"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("P_PATIENT_ID", OracleDbType.Int32).Value = fileNo;
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);

            List<Funsearchtxts> vp = new List<Funsearchtxts>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                Funsearchtxts v = new Funsearchtxts();
                v.num = dr["num"].ToString();
                vp.Add(v);

            }

            return vp;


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
        public static void InsertAdvancecashier(int FileNo, decimal AccountValue,int branchID)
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
                var AdvanceNo = Qu.GetMaxAdvanceNo().ToString();

                OracleCommand INSERTAppt = new OracleCommand("INSERT INTO PATIENT_ADVANCE_ACCOUNT (PAA_SEQ,PF_SEQ,ACCOUNT_BASE,ACCOUNT_BALANCE,ACCOUNT_CREATION_DATE,ACCOUNT_CREATED_BY,BRANCH_NO) VALUES ('" + AdvanceNo + "','" + FileNo + "','" + AccountValue + "','" + AccountValue + "',to_date('" + s + "', 'MM/DD/YYYY hh:mi:ss am'),'" + HttpContext.Current.Session["NAME_Emp"].ToString() + "','" + branchID + "')");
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