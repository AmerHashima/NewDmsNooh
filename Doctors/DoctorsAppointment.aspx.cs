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
    public partial class DoctorsAppointment : Page
    {
        public class FunAppointment
        {
            public string ID { get; set; }
            public string AppDate { get; set; }
            public string App_Date { get; set; }
            public string Duration { get; set; }
            public string FileNumber { get; set; }
            public string PatientNameEn { get; set; }
            public string Gender { get; set; }
            public string DoctorID { get; set; }
            public string P_TYPE { get; set; }
            public string AppType { get; set; }
            public string Purpose { get; set; }
            public string AppStatus { get; set; }
            public string paid { get; set; }
            public string CallStatus { get; set; }
            public string AppStatusId { get; set; }
            public string totalarrived { get; set; }
            public string totalActive { get; set; }
            public string totalTreated { get; set; }
            public string totalcancel { get; set; }
            public string totaldontcome { get; set; }
            public string TotalStatus { get; set; }
            public string Paid { get; set; }
            public string Insu { get; set; }
            public string App_DateNext { get; set; }


        }


        protected void Page_Load(object sender, EventArgs e)
        {
            this.Title = "Doctors Appointment";

            var g_IsLoggedIn = Session["Uname"] == null ? false : true;

            DataSet1TableAdapters.SEC_USERS_PERMISSIONTableAdapter PrScreen = new DataSet1TableAdapters.SEC_USERS_PERMISSIONTableAdapter();
            var Allow = PrScreen.GetSEC_USERS_PERMISSION().Where(a => a.USER_ID == int.Parse(HttpContext.Current.Session["UserId"].ToString()) && a.SCREEN_ID == int.Parse(ScreenID.Value) && a.F1 == 1).FirstOrDefault();

            if (Allow == null)
            {
                HttpContext.Current.Response.Redirect("~/AccessDeny.aspx");
            }
            else
            {

            }

            if (!g_IsLoggedIn)
            {
                Response.Redirect("/Login.aspx");
            }

            if (!IsPostBack)
            {
                BindBranches();
                BindStatus();

            }
        }


        private void BindBranches()
        {
            DataSet1TableAdapters.BRANCHESTableAdapter da = new DataSet1TableAdapters.BRANCHESTableAdapter();

            if (HttpContext.Current.Session["ALLBRANCH"].ToString() == "Y")
            {
                string SessionBrsnch = HttpContext.Current.Session["UserBranch"].ToString();
                DropBranch.DataSource = da.GetAllBranche().Where(a => a.REAL_BRANCH == "Y").OrderBy(a => a.BRANCH_NO);
                DropBranch.DataTextField = "BRANCH_NAME";
                DropBranch.DataValueField = "BRANCH_NO";
                DropBranch.SelectedValue = SessionBrsnch;
                DropBranch.DataBind();
            }
            else
            {
                DropBranch.DataSource = da.GetAllBranche().Where(a => a.REAL_BRANCH == "Y" && a.BRANCH_NO == int.Parse(HttpContext.Current.Session["UserBranch"].ToString()));
                DropBranch.DataTextField = "BRANCH_NAME";
                DropBranch.DataValueField = "BRANCH_NO";
                DropBranch.DataBind();
            }


        }


        private void BindStatus()
        {
            DataSet1TableAdapters.LOOKUP_CODETableAdapter da = new DataSet1TableAdapters.LOOKUP_CODETableAdapter();

            select_ApptStatus.DataSource = da.GetAllLookups().Where(a => a.LOOKUP_TYPE_ID == 4).OrderByDescending(a => a.LOOKUP_CODE_ID);
            select_ApptStatus.DataTextField = "LOOKUP_DESC";
            select_ApptStatus.DataValueField = "LOOKUP_CODE";
            select_ApptStatus.DataBind();
            select_ApptStatus.Items.Insert(0, new ListItem("All Status", "-1"));
        }




        [WebMethod(true)]
        public static dynamic GetAppointmentList(string dt, int branch_id, int docId, int statusId, int showCanceled)
        {
            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;


            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_DOCTORAPPOINTMENTLIST"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc

            cmd.Parameters.Add("A_DT", OracleDbType.Varchar2).Value = dt;
            cmd.Parameters.Add("A_BRANCH", OracleDbType.Int32).Value = branch_id;
            cmd.Parameters.Add("A_DOCID", OracleDbType.Int32).Value = docId;
            cmd.Parameters.Add("A_STATUS", OracleDbType.Int32).Value = statusId;
            cmd.Parameters.Add("A_SHOWCANCELED", OracleDbType.Int32).Value = showCanceled;
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);

            List<FunAppointment> vp = new List<FunAppointment>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                FunAppointment v = new FunAppointment();
                v.ID = dr["APPT_SEQ"].ToString();
                v.AppDate = Convert.ToDateTime(dr["APPT_DATE"]).ToString("hh:mm tt", CultureInfo.InvariantCulture);
                v.App_Date = Convert.ToDateTime(dr["APPT_DATE"]).ToString("dd/MM/yyyy", CultureInfo.InvariantCulture);
                v.Duration = dr["DURATION"].ToString();
                v.FileNumber = dr["PF_SEQ"].ToString();
                v.PatientNameEn = dr["PatientName"].ToString();
                v.CallStatus = dr["CallStatus"].ToString();
                v.DoctorID = dr["DocID"].ToString();
                v.P_TYPE = dr["P_TYPE"].ToString();
                v.AppType = dr["AppType"].ToString();
                v.Purpose = dr["Purpose"].ToString();
                v.AppStatus = dr["STATUSID"].ToString();
                v.AppStatusId = dr["AppStatusId"].ToString();
                v.Paid = dr["Paid"].ToString();
                v.Insu = dr["Insu"].ToString();
                v.totalarrived = dr["total_arrived"].ToString();
                v.totalActive = dr["total_Active"].ToString();
                v.totalTreated = dr["total_Treated"].ToString();
                v.totalcancel = dr["total_cancel"].ToString();
                v.totaldontcome = dr["total_dontcome"].ToString();
                v.TotalStatus = dr["TotalStatus"].ToString();

                vp.Add(v);


            }



            return vp;


        }




        [WebMethod(true)]
        public static dynamic GetNextApp(string dt, int PF_SEQ)
        {
            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;


            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_NEXTAPP"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("A_DT", OracleDbType.Varchar2).Value = dt;
            cmd.Parameters.Add("P_PF_SEQ", OracleDbType.Int32).Value = PF_SEQ;
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);

            List<FunAppointment> vp = new List<FunAppointment>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                FunAppointment v = new FunAppointment();
                v.App_DateNext = Convert.ToDateTime(dr["APPT_DATE"]).ToString("dd/M/yyyy hh:mm tt", CultureInfo.InvariantCulture);
                vp.Add(v);

            }



            return vp;


        }






    }
}