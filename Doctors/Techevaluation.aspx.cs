using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Globalization;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace NEWDMS.Doctors
{
    public partial class Techevaluation : System.Web.UI.Page
    {
        public class FunLABREQUEST
        {

            public string REQUEST_NO { set; get; }
            public string LabCode { set; get; }
            public string Lab_Name { set; get; }
            public string QTY { set; get; }
            public string REQUEST_DATE { set; get; }
            public string DEAD_DATE { set; get; }
            public string PF_SEQ { set; get; }
            public string NAME { set; get; }
            public string REQUESTSTATUS { set; get; }
            public string TECHNICIANNAME { set; get; }
            public string TechID { set; get; }
            public string TECHNICIANIMG { set; get; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {

        }



        [WebMethod(true)]
        public static dynamic LoadLabRequest(int DOCID, int RequestNo, int FileNo, string LabStatus , int TechID)
        {
            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;


            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_Doctor_request_techn"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("P_DocID", OracleDbType.Int32).Value = DOCID;
            cmd.Parameters.Add("P_REQUEST_NO", OracleDbType.Int32).Value = RequestNo;
            cmd.Parameters.Add("P_PF_SEQ", OracleDbType.Int32).Value = FileNo;
            cmd.Parameters.Add("P_Status", OracleDbType.Varchar2).Value = LabStatus;
            cmd.Parameters.Add("P_LAB_TECH", OracleDbType.Int32).Value = TechID;
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);

            List<FunLABREQUEST> vp = new List<FunLABREQUEST>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                FunLABREQUEST v = new FunLABREQUEST();
                v.REQUEST_NO = dr["REQUEST_NO"].ToString();
                v.LabCode = dr["LabCode"].ToString();
                v.Lab_Name = dr["Lab_Name"].ToString();
                v.QTY = dr["QTY"].ToString();
                v.REQUEST_DATE = Convert.ToDateTime(dr["REQUEST_DATE"]).ToString("dd/M/yyyy hh:mm tt", CultureInfo.InvariantCulture);
                v.DEAD_DATE = Convert.ToDateTime(dr["DEAD_DATE"]).ToString("dd/M/yyyy", CultureInfo.InvariantCulture);
                v.PF_SEQ = dr["PF_SEQ"].ToString();
                v.NAME   = dr["NAME"].ToString();
                v.REQUESTSTATUS  = dr["REQUESTSTATUS"].ToString();
                v.TECHNICIANNAME = dr["TECHNICIANNAME"].ToString();
                v.TECHNICIANIMG  = dr["TECHNICIANIMG"].ToString();
                v.TechID = dr["TechID"].ToString();
                vp.Add(v);
            }



            return vp;


        }


        [WebMethod(true)]
        public static void FunSaveEvaluation(int DOCID , int TechID , int EvalNumber,string txtNote, int REQUESTNO)
        {

            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            try
            {

                conn.Open();
                DateTime myDateTime = DateTime.Now;
                OracleCommand INSERTVisit = new OracleCommand("INSERT INTO LABTECHNICIANEVAL (DOCID,TECHID,EVALNUMBER,txtNote,REQUESTNO) VALUES ('" + DOCID + "','"+ TechID + "','"+ EvalNumber + "','"+ txtNote + "','"+ REQUESTNO + "' ) ");
                INSERTVisit.Connection = conn;
                INSERTVisit.CommandType = CommandType.Text;
                INSERTVisit.ExecuteNonQuery();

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