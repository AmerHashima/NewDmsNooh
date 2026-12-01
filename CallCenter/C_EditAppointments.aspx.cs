using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI.WebControls;



namespace NEWDMS.CallCenter
{
    public partial class C_EditAppointments : System.Web.UI.Page
    {
        public class EditFunsearchtxts
        {
            public string id { get; set; }
            public string fileNo { get; set; }
            public string name_en { get; set; }
            public string name_ar { get; set; }
            public string mobile { get; set; }
            public string civil { get; set; }
            public string num { get; set; }

        }


        public class GetApptID
        {
            public string BRANCHNO { get; set; }
            public string PFSEQ { get; set; }
            public string enName { get; set; }
            public string EMPID { get; set; }
            public string DOCREQUESTED { get; set; }
            public string REGISTEREDWAY { get; set; }
            public string APPTNATURE { get; set; }
            public string Bleaching { get; set; }
            public string Implant { get; set; }
            public string Pinking { get; set; }
            public string APPTDATE { get; set; }
            public string DURATION { get; set; }
            public string STATUS { get; set; }
            public string ARRIVEDTIME { get; set; }
            public string CALLSTATUS { get; set; }
            public string CANCELREASON { get; set; }
            public string REGISTRATIONNOTE { get; set; }
            public string CREATEDBY { get; set; }
            public string CREATEDDATE { get; set; }
            public string UPDATEDBY { get; set; }
            public string UPDATEDDATE { get; set; }


        }


        protected void Page_Load(object sender, EventArgs e)
        {

            this.Title = "Edit Appointment";

            var g_IsLoggedIn = Session["Uname"] == null ? false : true;

            if (!g_IsLoggedIn)
            {
                Response.Redirect("/Login.aspx", true);
            }

            if (!Page.IsPostBack)
            {
                BindBranches();
                DAllDoctors();
                BindPurpose();
                BindStatus();
                selectBleaching();
                selectImplant();
                selectPinkingGum();
                selectCallstatus();
                BindCancel();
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
            cmd.Parameters.Add("P_Branch", OracleDbType.Int32).Value = dropbranch.SelectedValue;
            cmd.Parameters.Add("CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);


            dropdoctor.DataSource = ds;
            dropdoctor.DataTextField = "EMP_NAME_AR";
            dropdoctor.DataValueField = "EMP_ID";
            dropdoctor.DataBind();
            
        }


        protected void dropChangeDocBranch_SelectedIndexChanged(object sender, EventArgs e)
        {
            DAllDoctors();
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

          
                List<EditFunsearchtxts> vp = new List<EditFunsearchtxts>();

                foreach (DataRow dr in ds.Tables[0].Rows)
                {
                    EditFunsearchtxts v = new EditFunsearchtxts();
                    v.id = dr["PF_SEQ"].ToString();
                    v.fileNo = dr["FILE_NO"].ToString();
                    v.name_en = dr["NAME"].ToString();
                    v.name_ar = dr["NAME_AR"].ToString();
                    v.mobile = dr["PATIENT_MOBILE"].ToString();
                    v.civil = dr["CIVIL_ID"].ToString();
                    vp.Add(v);

                }

                return vp;
            

        }


        [WebMethod(true)]
        public static dynamic CheckNew_OLD_Patient(int fileNo)
        {


            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_CheckNew_OLD_Patient"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("P_PATIENT_ID", OracleDbType.Int32).Value = fileNo;
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);

            List<EditFunsearchtxts> vp = new List<EditFunsearchtxts>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                EditFunsearchtxts v = new EditFunsearchtxts();
                v.num = dr["num"].ToString();
                vp.Add(v);

            }

            return vp;


        }

        private void BindBranches()
        {
            DataSet1TableAdapters.BRANCHESTableAdapter da = new DataSet1TableAdapters.BRANCHESTableAdapter();

            string SessionBrsnch = Request.QueryString["BranchID"];
            dropbranch.DataSource = da.GetAllBranche().Where(a => a.REAL_BRANCH == "Y");
            dropbranch.DataTextField = "BRANCH_NAME";
            dropbranch.DataValueField = "BRANCH_NO";
            dropbranch.SelectedValue = SessionBrsnch;
            dropbranch.DataBind();


        }

        //[WebMethod(true)]
        //public static dynamic GetBranchEdit(int dropbranch)
        //{
        //    DataSet1TableAdapters.BRANCHESTableAdapter da = new DataSet1TableAdapters.BRANCHESTableAdapter();

        //    var BRANCH_NAMEById = da.GetAllBranche().Where(a => a.BRANCH_NO == dropbranch).Select(p => new
        //    {
        //        ID = p.BRANCH_NO,
        //        BRANCHNAME = p.BRANCH_NAME,

        //    });
        //    return BRANCH_NAMEById;
        //}


        private void BindPurpose()
        {
            DataSet1TableAdapters.LOOKUP_CODETableAdapter da = new DataSet1TableAdapters.LOOKUP_CODETableAdapter();



            select_ApptPurpose.DataSource = da.GetAllLookups().Where(a => a.LOOKUP_TYPE_ID == 6).OrderBy(a => a.LOOKUP_CODE_ID);
            select_ApptPurpose.DataTextField = "LOOKUP_DESC";
            select_ApptPurpose.DataValueField = "LOOKUP_CODE";
            select_ApptPurpose.DataBind();

        }

        private void BindCancel()
        {
            DataSet1TableAdapters.CANCEL_REASONSTableAdapter da = new DataSet1TableAdapters.CANCEL_REASONSTableAdapter();

            DropCancelRes.DataSource = da.GetCancelRes().OrderBy(a => a.CR_ID);
            DropCancelRes.DataTextField = "CANCEL_RESON_DESC";
            DropCancelRes.DataValueField = "CR_ID";
            DropCancelRes.DataBind();
            DropCancelRes.Items.Insert(0, new ListItem("", ""));

        }


        private void BindStatus()
        {
            DataSet1TableAdapters.LOOKUP_CODETableAdapter da = new DataSet1TableAdapters.LOOKUP_CODETableAdapter();

            select_ApptStatus.DataSource = da.GetAllLookups().Where(a => a.LOOKUP_TYPE_ID == 4).OrderByDescending(a => a.LOOKUP_CODE_ID);
            select_ApptStatus.DataTextField = "LOOKUP_DESC";
            select_ApptStatus.DataValueField = "LOOKUP_CODE";
            select_ApptStatus.DataBind();
            //  select_ApptStatus.Items.Insert(0, new ListItem("All Status", "-1"));
        }


        private void selectCallstatus()
        {
            DataSet1TableAdapters.PAT_CALL_STATUSTableAdapter da = new DataSet1TableAdapters.PAT_CALL_STATUSTableAdapter();

            select_Call_status.DataSource = da.GetData().OrderBy(a => a.STS_ID);
            select_Call_status.DataTextField = "STS_DESC";
            select_Call_status.DataValueField = "STS_ID";
            select_Call_status.DataBind();
            select_Call_status.Items.Insert(0, new ListItem(" ", ""));
        }


        private void selectBleaching()
        {
            DataSet1TableAdapters.BLEACHING_DEVICETableAdapter da = new DataSet1TableAdapters.BLEACHING_DEVICETableAdapter();

            select_Bleaching.DataSource = da.GetGetBleachingDevice().Where(a => a.ACTIVE == "1");
            select_Bleaching.DataTextField = "BL_DEVICE_DESC";
            select_Bleaching.DataValueField = "BL_DEVICE_ID";
            select_Bleaching.DataBind();
            select_Bleaching.Items.Insert(0, new ListItem("", ""));
        }

        private void selectImplant()
        {
            DataSet1TableAdapters.IMPLANT_DEVICETableAdapter da = new DataSet1TableAdapters.IMPLANT_DEVICETableAdapter();

            select_Implant.DataSource = da.GetImplantDevice().Where(a => a.ACTIVE == "1");
            select_Implant.DataTextField = "IM_DEVICE_DESC";
            select_Implant.DataValueField = "IM_DEVICE_ID";
            select_Implant.DataBind();
            select_Implant.Items.Insert(0, new ListItem("", ""));
        }

        private void selectPinkingGum()
        {
            DataSet1TableAdapters.PROVIDING_DEVICETableAdapter da = new DataSet1TableAdapters.PROVIDING_DEVICETableAdapter();

            select_PinkingGum.DataSource = da.GetPROVIDINGDevice().Where(a => a.ACTIVE == "1");
            select_PinkingGum.DataTextField = "PR_DEVICE_DESC";
            select_PinkingGum.DataValueField = "PR_DEVICE_ID";
            select_PinkingGum.DataBind();
            select_PinkingGum.Items.Insert(0, new ListItem("", ""));
        }




        [WebMethod(true)]
        public static dynamic GetAppointmentByID(int Appt)
        {

            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;


            //  DateTime date = WebHelper.DateFormat(dt);

            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_GetAppForEdit"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("P_AppID", OracleDbType.Int32).Value = Appt;
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);

            List<GetApptID> vp = new List<GetApptID>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                GetApptID v = new GetApptID();
                v.BRANCHNO = dr["BRANCH_NO"].ToString();
                v.PFSEQ = dr["PF_SEQ"].ToString();
                v.enName = dr["enName"].ToString();
                v.EMPID = dr["EMP_ID"].ToString();
                v.DOCREQUESTED = dr["DOC_REQUESTED"].ToString();
                v.REGISTEREDWAY = dr["REGISTERED_WAY"].ToString();
                v.APPTNATURE = dr["APPT_NATURE"].ToString();
                v.Bleaching = dr["Bleaching"].ToString();
                v.Implant = dr["Implant"].ToString();
                v.Pinking = dr["Pinking"].ToString();
                v.APPTDATE = Convert.ToDateTime(dr["APPT_DATE"]).ToString("dd/MM/yyyy hh:mm tt");
                v.DURATION = dr["DURATION"].ToString();
                v.STATUS = dr["STATUS"].ToString();
                v.ARRIVEDTIME = dr["ARRIVED_TIME"].ToString() == "" ? "" : Convert.ToDateTime(dr["ARRIVED_TIME"]).ToString("dd/MM/yyyy hh:mm tt");
                v.CALLSTATUS = dr["CALL_STATUS"].ToString();
                v.CANCELREASON = dr["CANCEL_REASON"].ToString();
                v.REGISTRATIONNOTE = dr["REGISTRATION_NOTE"].ToString();
                v.CREATEDBY = dr["CREATED_BY"].ToString();
                v.CREATEDDATE = Convert.ToDateTime(dr["CREATED_DATE"]).ToString("dd/MM/yyyy hh:mm tt");
                v.UPDATEDBY = dr["UPDATED_BY"].ToString();
                v.UPDATEDDATE = dr["UPDATED_DATE"].ToString() == "" ? "" : Convert.ToDateTime(dr["UPDATED_DATE"]).ToString("dd/MM/yyyy hh:mm tt");

                vp.Add(v);


            }

            return vp;


        }



        [WebMethod(true)]
        public static void EditAppointment(int AppID, string dt, int FileNo, int Doctor, int ApptStatus, int ApptType, int Duration, string RegNotes, int ApptPurpose, string DocRequest, string CallStatus, string Bleaching, string Implant, string PinkingGum, string C_Resons, string P_type)
        {
            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            try
            {
                conn.Open();

                DateTime myDateTime = DateTime.Now;
                OracleCommand UpdateBranch = new OracleCommand("UPDATE APPOINTMENT SET APPT_DATE =to_date('" + dt + "','DD/MM/YYYY HH:MI AM'),PF_SEQ = '" + FileNo + "',EMP_ID='" + Doctor + "',DOC_REQUESTED='" + DocRequest + "',REGISTERED_WAY='" + ApptType + "',APPT_NATURE='" + ApptPurpose + "',DURATION='" + Duration + "',STATUS='" + ApptStatus + "',CALL_STATUS='" + CallStatus + "',REGISTRATION_NOTE='" + RegNotes + "',BL_DEVICE_ID='" + Bleaching + "',IM_DEVICE_ID='" + Implant + "',PR_DEVICE_ID='" + PinkingGum + "',CANCEL_REASON= '" + C_Resons + "',UPDATED_BY='" + HttpContext.Current.Session["NAME_Emp"].ToString() + "',UPDATED_DATE= to_date('" + myDateTime + "', 'MM/DD/YYYY hh:mi:ss am'),P_TYPE='" + P_type + "'  WHERE APPT_SEQ = '" + AppID + "'  ", conn);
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




    }
}