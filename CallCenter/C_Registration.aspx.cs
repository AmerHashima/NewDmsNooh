using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Globalization;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI.WebControls;

namespace NEWDMS.CallCenter
{
    public partial class C_Registration : System.Web.UI.Page
    {
        public class FunAppointment
        {
            public string ID { get; set; }
            public string AppDate { get; set; }
            public string Duration { get; set; }
            public string FileNumber { get; set; }
            public string PatientNameEn { get; set; }
            public string Gender { get; set; }
            public string Mobile { get; set; }
            public string DoctorName { get; set; }
            public string DoctorID { get; set; }
            public string P_TYPE { get; set; }
            public string Sources { get; set; }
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
            public string CREATEBY { get; set; }
            public string DATEOFSCHDULE { get; set; }
            public string qty { get; set; }

        }
        protected void Page_Load(object sender, EventArgs e)
        {

            this.Title = "Appointment";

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
                DAllDoctors();
                BindStatus();
                BindDropSources();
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
            cmd.Parameters.Add("P_Branch", OracleDbType.Int32).Value = int.Parse(DropBranch.SelectedValue);
            cmd.Parameters.Add("CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);


            select_Doctor.DataSource = ds;
            select_Doctor.DataTextField = "EMP_NAME_AR";
            select_Doctor.DataValueField = "EMP_ID";
            select_Doctor.DataBind();
            select_Doctor.Items.Insert(0, new ListItem("All Doctors", "-1"));


        }



        private void BindBranches()
        {
            DataSet1TableAdapters.BRANCHESTableAdapter da = new DataSet1TableAdapters.BRANCHESTableAdapter();
            DropBranch.DataSource = da.GetAllBranche().Where(a => a.REAL_BRANCH == "Y").OrderBy(a => a.BRANCH_NO);
            DropBranch.DataTextField = "BRANCH_NAME";
            DropBranch.DataValueField = "BRANCH_NO";
            DropBranch.DataBind();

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

        private void BindDropSources()
        {
            DataSet1TableAdapters.LOOKUP_CODETableAdapter da = new DataSet1TableAdapters.LOOKUP_CODETableAdapter();

            DropSources.DataSource = da.GetAllLookups().Where(a => a.LOOKUP_TYPE_ID == 5);
            DropSources.DataTextField = "LOOKUP_DESC";
            DropSources.DataValueField = "LOOKUP_CODE";
            DropSources.DataBind();
            DropSources.Items.Insert(0, new ListItem("All Sources", "-1"));
        }




        //[WebMethod(true)]
        //public static void SMS_message(int branch_id)
        //{

        //    ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
        //    OracleConnection conn = new OracleConnection();
        //    conn.ConnectionString = connectionStringSettings.ConnectionString;

        //    DataSet ds = new DataSet();
        //    OracleCommand cmd = new OracleCommand();
        //    OracleDataAdapter adap = new OracleDataAdapter(cmd);
        //    cmd.Connection = conn; //database connection
        //    cmd.CommandText = "SP_Check_SMS_message"; //  Stored procedure name
        //    cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
        //    cmd.Parameters.Add("A_BRANCH", OracleDbType.Int32).Value = branch_id;
        //    cmd.Parameters.Add("CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
        //    adap.Fill(ds);


        //    // var items = DALCl.Get<Appointment>("WHERE DATEADD(dd, 0, DATEDIFF(dd, 0, app_date)) >= DATEADD(DAY, -1, GETDATE()) and  DATEADD(dd, 0, DATEDIFF(dd, 0, app_date)) <= DATEADD(DAY, 1, GETDATE()) AND  app_type = 1 AND app_status = 1 ");
        //    foreach (DataRow dr in ds.Tables[0].Rows)
        //    {
        //        if (dr["SMS_STS"].ToString() == "")
        //        {
        //            System.Net.WebClient client = new System.Net.WebClient();
        //            string baseurl = "http://62.215.226.174/fccsms_P.aspx?UID=tijuser&P=tjdnt&S=TIJANDENTAL&G=965" + dr["MOBILE"].ToString() + "&M= نود تذكيرك بميعاد مركز تيجان الدولي فرع '"+ dr["BRANCHNO"].ToString() + "' بتاريخ " + Convert.ToDateTime(dr["APPT_DATE"]).ToString("dd/MM/yyyy hh:mm tt", CultureInfo.InvariantCulture) + "&L=A";
        //            Stream data = client.OpenRead(baseurl);
        //            StreamReader reader = new StreamReader(data); string s = reader.ReadToEnd();
        //            data.Close();
        //            reader.Close();
        //        }

        //        try
        //        {

        //        conn.Open();
        //        DateTime myDateTime = DateTime.Now;
        //        OracleCommand UpdateBranch = new OracleCommand("UPDATE APPOINTMENT SET SMS_STS = '1'  WHERE APPT_DATE >= SYSDATE - 1  AND  APPT_DATE <= SYSDATE + 1 AND REGISTERED_WAY = '1' AND STATUS = '1'  ", conn);
        //        UpdateBranch.Connection = conn;
        //        UpdateBranch.CommandType = CommandType.Text;
        //        UpdateBranch.ExecuteNonQuery();
        //        }
        //        catch (System.Data.ConstraintException ex)
        //        {
        //            Console.WriteLine("Exception of type {0} occurred.", ex.GetType());
        //        }
        //        finally
        //        {
        //            conn.Close();
        //        }


        //    }
        //}





        [WebMethod(true)]
        public static dynamic GetAppointmentList(string dt, int branch_id, int docId, int statusId, int Sources, string pType, int showCanceled)
        {
            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;


            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_APPOINTMENTLISTCODE"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc

            cmd.Parameters.Add("A_DT", OracleDbType.Varchar2).Value = dt;
            cmd.Parameters.Add("A_BRANCH", OracleDbType.Int32).Value = branch_id;
            cmd.Parameters.Add("A_DOCID", OracleDbType.Int32).Value = docId;
            cmd.Parameters.Add("A_STATUS", OracleDbType.Int32).Value = statusId;
            cmd.Parameters.Add("A_SOURCE", OracleDbType.Int32).Value = Sources;
            cmd.Parameters.Add("A_SHOWCANCELED", OracleDbType.Int32).Value = showCanceled;
            cmd.Parameters.Add("A_PTYPE", OracleDbType.NVarchar2).Value = pType;
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);

            List<FunAppointment> vp = new List<FunAppointment>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                FunAppointment v = new FunAppointment();
                v.ID = dr["APPT_SEQ"].ToString();
                v.AppDate = Convert.ToDateTime(dr["APPT_DATE"]).ToString("hh:mm tt", CultureInfo.InvariantCulture);
                v.Duration = dr["DURATION"].ToString();
                v.FileNumber = dr["PF_SEQ"].ToString();
                v.PatientNameEn = dr["PatientName"].ToString();
                v.Mobile = dr["Mobile"].ToString();
                v.CallStatus = dr["CallStatus"].ToString();
                v.DoctorName = dr["DocName"].ToString();
                v.DoctorID = dr["DocID"].ToString();
                v.P_TYPE = dr["P_TYPE"].ToString();
                v.Sources = dr["PSource"].ToString();
                v.Purpose = dr["Purpose"].ToString();
                v.AppStatus = dr["STATUSID"].ToString();
                v.AppStatusId = dr["AppStatusId"].ToString();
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
        public static dynamic GetEmergencyList(string dt, int branch_id, int docId, int statusId, int Sources, string pType, int showCanceled)
        {
            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;




            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_EmergencyLISTCODE"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc

            cmd.Parameters.Add("A_DT", OracleDbType.Varchar2).Value = dt;
            cmd.Parameters.Add("A_BRANCH", OracleDbType.Int32).Value = branch_id;
            cmd.Parameters.Add("A_DOCID", OracleDbType.Int32).Value = docId;
            cmd.Parameters.Add("A_STATUS", OracleDbType.Int32).Value = statusId;
            cmd.Parameters.Add("A_SOURCE", OracleDbType.Int32).Value = Sources;
            cmd.Parameters.Add("A_SHOWCANCELED", OracleDbType.Int32).Value = showCanceled;
            cmd.Parameters.Add("A_PTYPE", OracleDbType.NVarchar2).Value = pType;
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);

            List<FunAppointment> vp = new List<FunAppointment>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                FunAppointment v = new FunAppointment();
                v.ID = dr["APPT_SEQ"].ToString();
                v.AppDate = Convert.ToDateTime(dr["APPT_DATE"]).ToString("hh:mm:ss tt", CultureInfo.InvariantCulture);
                v.FileNumber = dr["PF_SEQ"].ToString();
                v.PatientNameEn = dr["PatientName"].ToString();
                v.Mobile = dr["Mobile"].ToString();
                v.CallStatus = dr["CallStatus"].ToString();
                v.DoctorName = dr["DocName"].ToString();
                v.DoctorID = dr["DocID"].ToString();
                v.P_TYPE = dr["P_TYPE"].ToString();
                v.Sources = dr["PSource"].ToString();
                v.Purpose = dr["Purpose"].ToString();
                v.AppStatus = dr["STATUSID"].ToString();
                v.AppStatusId = dr["AppStatusId"].ToString();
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

        protected void DropBranch_SelectedIndexChanged(object sender, EventArgs e)
        {
            DAllDoctors();
        }




        [WebMethod(true)]
        public static dynamic GetNothification()
        {
            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;


            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_GetNothification"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);

            List<FunAppointment> vp = new List<FunAppointment>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                FunAppointment v = new FunAppointment();
                v.DoctorName = dr["DocName"].ToString();
                v.CREATEBY = dr["CREATE_BY"].ToString();
                v.DATEOFSCHDULE = Convert.ToDateTime(dr["DATEOFSCHDULE"]).ToString("dd/MM/yyyy", CultureInfo.InvariantCulture);
                v.qty = dr["qty"].ToString();
                vp.Add(v);


            }
            return vp;


        }


    }
}