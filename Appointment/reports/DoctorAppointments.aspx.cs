using Oracle.ManagedDataAccess.Client;
using System;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI.WebControls;

namespace NEWDMS.Appointment.reports
{
    public partial class DoctorAppointments : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            this.Title = "Doctor Appointment";

            BindBranches();
            DAllDoctors();
            BindPurpose();
        }


        private void BindBranches()
        {
            DataSet1TableAdapters.BRANCHESTableAdapter da = new DataSet1TableAdapters.BRANCHESTableAdapter();


            if (HttpContext.Current.Session["ALLBRANCH"].ToString() == "Y" || HttpContext.Current.Session["DESIGID"].ToString() == "58")
            {
                ddlBranch.DataSource = da.GetAllBranche().Where(a => a.REAL_BRANCH == "Y");
                ddlBranch.DataTextField = "BRANCH_NAME";
                ddlBranch.DataValueField = "BRANCH_NO";
                ddlBranch.DataBind();
                ddlBranch.Items.Insert(0, new ListItem("All Branch", "-1"));
            }
            else
            {
                ddlBranch.DataSource = da.GetAllBranche().Where(a => a.REAL_BRANCH == "Y" && a.BRANCH_NO == int.Parse(HttpContext.Current.Session["UserBranch"].ToString()));
                ddlBranch.DataTextField = "BRANCH_NAME";
                ddlBranch.DataValueField = "BRANCH_NO";
                ddlBranch.DataBind();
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
            select_Doctor.DataTextField = "EMP_NAME_AR";
            select_Doctor.DataValueField = "EMP_ID";
            select_Doctor.DataBind();
            select_Doctor.Items.Insert(0, new ListItem("All Doctors", "-1"));


        }

        

        private void BindPurpose()
        {
            DataSet1TableAdapters.LOOKUP_CODETableAdapter da = new DataSet1TableAdapters.LOOKUP_CODETableAdapter();

            select_ApptPurpose.DataSource = da.GetAllLookups().Where(a => a.LOOKUP_TYPE_ID == 6).OrderBy(a => a.LOOKUP_CODE_ID);
            select_ApptPurpose.DataTextField = "LOOKUP_DESC";
            select_ApptPurpose.DataValueField = "LOOKUP_CODE";
            select_ApptPurpose.DataBind();
            select_ApptPurpose.Items.Insert(0, new ListItem("All Status", "-1"));
        }

    }
}