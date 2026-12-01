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

namespace NEWDMS.Manager
{
    public partial class ResetAdvancePatien : System.Web.UI.Page
    {
        public class Funsearchtxts
        {
            public string id { get; set; }
            public string fileNo { get; set; }
            public string name_en { get; set; }
            public string Mobile { get; set; }
            public string CIVILID { get; set; }

        }

        public class FunAdvancebypatient
        {

            public string ACCOUNT_BALANCE { get; set; }
            public string PAA_SEQ { get; set; }

        }
        protected void Page_Load(object sender, EventArgs e)
        {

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
                v.Mobile = dr["PATIENT_MOBILE"].ToString();
                v.CIVILID = dr["CIVIL_ID"].ToString();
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
                v.ACCOUNT_BALANCE = dr["ACCOUNT_BALANCE"].ToString();
                v.PAA_SEQ = dr["PAA_SEQ"].ToString();
                vp.Add(v);

            }

            return vp;


        }



        [WebMethod(true)]
        public static void SaveInsert(int PAA_SEQ, int PF_SEQ, decimal BALANCE_BEFORE, decimal BALANCE_AFTER, string TRX_DATE)
        {

            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            try
            {
                conn.Open();


                OracleCommand INSERTVisit1 = new OracleCommand("INSERT INTO ACCOUNT_INFO (PAA_SEQ,ACT_STATUS,PF_SEQ,TRX_TYPE,BALANCE_BEFORE,BALANCE_AFTER,TRX_BY,TRX_DATE) VALUES ('" + PAA_SEQ + "','C','"
                    + PF_SEQ + "','RESET','"
                    + BALANCE_BEFORE + "','"+ (BALANCE_BEFORE - BALANCE_AFTER) + "','"
                    + HttpContext.Current.Session["Uname"].ToString() + "',to_date('" + TRX_DATE + "','DD/MM/YYYY HH:MI AM') )");

                INSERTVisit1.Connection = conn;
                INSERTVisit1.CommandType = CommandType.Text;
                INSERTVisit1.ExecuteNonQuery();


                OracleCommand UpdateAccount = new OracleCommand("UPDATE PATIENT_ADVANCE_ACCOUNT SET ACCOUNT_BALANCE='"+ (BALANCE_BEFORE - BALANCE_AFTER) + "' , ACCOUNT_UPDATED_BY='" + HttpContext.Current.Session["NAME_Emp"].ToString() + "'  WHERE PF_SEQ = '" + PF_SEQ + "'  ", conn);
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