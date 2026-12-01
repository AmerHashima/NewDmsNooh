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

namespace NEWDMS.Doctors
{
    public partial class CommissionForEveryDr : System.Web.UI.Page
    {

        public class FunCommForDoctor
        {

            public string DOC_COMM { set; get; }
            public string TARGET { set; get; }
            public string NET_IN { set; get; }
            public string INSU_IN { set; get; }
            public string TOTAL_IN { set; get; }
            public string AFTER_TARGET { set; get; }
            public string GAINED { set; get; }

        }

        protected void Page_Load(object sender, EventArgs e)
        {
            BindBranches();
        }



        private void BindBranches()
        {
            DataSet1TableAdapters.BRANCHESTableAdapter da = new DataSet1TableAdapters.BRANCHESTableAdapter();

            string SessionBrsnch = HttpContext.Current.Session["UserBranch"].ToString();
            select_Branch.DataSource = da.GetAllBranche().Where(a => a.REAL_BRANCH == "Y");
            select_Branch.DataTextField = "BRANCH_NAME";
            select_Branch.DataValueField = "BRANCH_NO";
            select_Branch.SelectedValue = SessionBrsnch;
            select_Branch.DataBind();


        }


        [WebMethod(true)]
        public static dynamic GetDoctorCommission(string Month, int emp_id, int BRANCH)
        {
            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;


            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_COMMISIONFORDOC"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("p_month", OracleDbType.Varchar2).Value = Month;
            cmd.Parameters.Add("p_emp_id", OracleDbType.Int32).Value = emp_id;
            cmd.Parameters.Add("P_BRANCH", OracleDbType.Int32).Value = BRANCH;
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);

            List<FunCommForDoctor> vp = new List<FunCommForDoctor>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                FunCommForDoctor v = new FunCommForDoctor();
                v.DOC_COMM = dr["DOC_COMM"].ToString();
                v.TARGET = dr["TARGET"].ToString();
                v.NET_IN = dr["NET_IN"].ToString();
                v.INSU_IN = dr["INSU_IN"].ToString();
                v.TOTAL_IN = dr["TOTAL_IN"].ToString();
                v.AFTER_TARGET = dr["AFTER_TARGET"].ToString();
                v.GAINED = dr["GAINED"].ToString();
                vp.Add(v);


            }

            return vp;


        }




    }
}