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
    public class FunSEARCHBILLUNPAID
    {

        public string PatientFile { set; get; }
        public string Name_EN { set; get; }
        public string Name_AR { set; get; }
        public string PatientMobile { set; get; }

    }
    public partial class QuickSearchUnpaid : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }


        [WebMethod(true)]
        public static dynamic SEARCHBILLUNPAID(string D_Date, int Branch)
        {
            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;


            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_SEARCHBILLUNPAID"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc

            cmd.Parameters.Add("A_dt", OracleDbType.Varchar2).Value = D_Date;
            cmd.Parameters.Add("A_Branch", OracleDbType.Int32).Value = Branch;
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);

            List<FunSEARCHBILLUNPAID> vp = new List<FunSEARCHBILLUNPAID>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                FunSEARCHBILLUNPAID v = new FunSEARCHBILLUNPAID();
                v.PatientFile = dr["PF_SEQ"].ToString();
                v.Name_EN = dr["NAME"].ToString();
                v.Name_AR = dr["NAME_AR"].ToString();
                v.PatientMobile = dr["PATIENT_MOBILE"].ToString();
                vp.Add(v);


            }



            return vp;


        }
        
        [WebMethod(true)]
        public static dynamic SEARCHBILLPAID(string D_Date, int Branch)
        {
            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;


            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_SEARCHBILLPAID"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("A_dt", OracleDbType.Varchar2).Value = D_Date;
            cmd.Parameters.Add("A_Branch", OracleDbType.Int32).Value = Branch;
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);

            List<FunSEARCHBILLUNPAID> vp = new List<FunSEARCHBILLUNPAID>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                FunSEARCHBILLUNPAID v = new FunSEARCHBILLUNPAID();
                v.PatientFile = dr["PF_SEQ"].ToString();
                v.Name_EN = dr["NAME"].ToString();
                v.Name_AR = dr["NAME_AR"].ToString();
                v.PatientMobile = dr["PATIENT_MOBILE"].ToString();
                vp.Add(v);


            }



            return vp;


        }
    }
}