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

namespace NEWDMS.Lab
{
    public partial class LabRequestsDoctots : System.Web.UI.Page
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
            public string N_tech { set; get; }

        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindBranches();
                DAllDoctors();
            }
        }

        private void BindBranches()
        {
            DataSet1TableAdapters.BRANCHESTableAdapter da = new DataSet1TableAdapters.BRANCHESTableAdapter();

            ddlBranch.DataSource = da.GetAllBranche().Where(a => a.REAL_BRANCH == "Y");
            ddlBranch.DataTextField = "BRANCH_NAME";
            ddlBranch.DataValueField = "BRANCH_NO";
            ddlBranch.DataBind();
            ddlBranch.Items.Insert(0, new ListItem("All Branch", "-1"));

        }



        [WebMethod(true)]
        public static dynamic GetAllTechinchan()
        {
            DataSet1TableAdapters.LABTECHNICIANTableAdapter da = new DataSet1TableAdapters.LABTECHNICIANTableAdapter();

            var status = da.GetLapTech().Select(b => new
            {
                ID = b.ID,
                Name = b.TECHNICIANNAME
            });
            return status;
        }

        [WebMethod(true)]
        public static void SaveTechName(int REQUESTNO, int HidTechID)
        {
            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            try
            {
                conn.Open();

                DateTime myDateTime = DateTime.Now;
                OracleCommand UpdateBranch = new OracleCommand("UPDATE LAB_REQUEST SET LAB_TECH ='" + HidTechID + "'  WHERE REQUEST_NO = '" + REQUESTNO + "'  ", conn);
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

        private void DAllDoctors()
        {

            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_getDoctors"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("P_Branch", OracleDbType.Int32).Value = int.Parse(ddlBranch.SelectedValue);
            cmd.Parameters.Add("CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);


            select_Doctor.DataSource = ds;
            select_Doctor.DataTextField = "EMP_NAME";
            select_Doctor.DataValueField = "EMP_ID";
            select_Doctor.DataBind();
            select_Doctor.Items.Insert(0, new ListItem("All Doctors", "-1"));


        }



        [WebMethod(true)]
        public static dynamic LoadLabRequest(int DOCID, int RequestNo, int FileNo, string LabStatus)
        {
            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;


            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_DOCTOR_REQUEST"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("P_DocID", OracleDbType.Int32).Value = DOCID;
            cmd.Parameters.Add("P_REQUEST_NO", OracleDbType.Int32).Value = RequestNo;
            cmd.Parameters.Add("P_PF_SEQ", OracleDbType.Int32).Value = FileNo;
            cmd.Parameters.Add("P_Status", OracleDbType.Varchar2).Value = LabStatus;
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
                v.NAME = dr["NAME"].ToString();
                v.REQUESTSTATUS = dr["REQUESTSTATUS"].ToString();
                v.N_tech = dr["N_tech"].ToString();
                vp.Add(v);


            }



            return vp;


        }

        protected void DropBranch_SelectedIndexChanged(object sender, EventArgs e)
        {
            DAllDoctors();
        }


    }
}