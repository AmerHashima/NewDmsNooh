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


namespace NEWDMS.CallCenter
{

    public partial class C_AddAppointment : System.Web.UI.Page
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

        protected void Page_Load(object sender, EventArgs e)
        {
            this.Title = "Add Appointment";

            var g_IsLoggedIn = Session["Uname"] == null ? false : true;

            if (!g_IsLoggedIn)
            {
                Response.Redirect("/Login.aspx", true);
            }

            if (!IsPostBack)
            {

                BindBranches();
                DAllDoctors();
                BindPurpose();
                BindStatus();
                selectCallstatus();
                selectBleaching();
                selectImplant();
                selectPinkingGum();
                txtcreatedby.Text = HttpContext.Current.Session["NAME_Emp"].ToString();
                txtcreatedate.Text = DateTime.Now.ToString("dd/MM/yyyy hh:mm tt");

            }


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

        private void BindStatus()
        {
            DataSet1TableAdapters.LOOKUP_CODETableAdapter da = new DataSet1TableAdapters.LOOKUP_CODETableAdapter();

            select_ApptStatus.DataSource = da.GetAllLookups().Where(a => a.LOOKUP_TYPE_ID == 4 && a.LOOKUP_CODE != "4").OrderByDescending(a => a.LOOKUP_CODE_ID);
            select_ApptStatus.DataTextField = "LOOKUP_DESC";
            select_ApptStatus.DataValueField = "LOOKUP_CODE";
            select_ApptStatus.DataBind();
            //  select_ApptStatus.Items.Insert(0, new ListItem("All Status", "-1"));
        }

        private void BindPurpose()
        {
            DataSet1TableAdapters.LOOKUP_CODETableAdapter da = new DataSet1TableAdapters.LOOKUP_CODETableAdapter();



            select_ApptPurpose.DataSource = da.GetAllLookups().Where(a => a.LOOKUP_TYPE_ID == 6).OrderBy(a => a.LOOKUP_CODE_ID);
            select_ApptPurpose.DataTextField = "LOOKUP_DESC";
            select_ApptPurpose.DataValueField = "LOOKUP_CODE";
            select_ApptPurpose.DataBind();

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



        private void BindBranches()
        {
            DataSet1TableAdapters.BRANCHESTableAdapter da = new DataSet1TableAdapters.BRANCHESTableAdapter();

            string SessionBrsnch = Request.QueryString["BranchID"];
            select_Branch.DataSource = da.GetAllBranche().Where(a => a.REAL_BRANCH == "Y");
            select_Branch.DataTextField = "BRANCH_NAME";
            select_Branch.DataValueField = "BRANCH_NO";
            select_Branch.SelectedValue = SessionBrsnch;
            select_Branch.DataBind();


        }


        protected void dropChangeDocBranch_SelectedIndexChanged(object sender, EventArgs e)
        {
            DAllDoctors();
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
            cmd.Parameters.Add("P_Branch", OracleDbType.Int32).Value = select_Branch.SelectedValue;
            cmd.Parameters.Add("CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);


            dropdoctor.DataSource = ds;
            dropdoctor.DataTextField = "EMP_NAME_AR";
            dropdoctor.DataValueField = "EMP_ID";
            dropdoctor.DataBind();
            dropdoctor.Items.Insert(0, new ListItem(" ", ""));


        }




        public class BranchNamess
        {
            public string BranchNameTop;
            public string IDs;
        }

        [WebMethod(true)]
        public static dynamic GetpatientsName(int fileNo, string Branch)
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

            var CivilIDEx = ds.Tables[0].Rows[0]["BRANCH_NO"].ToString();

            BranchNamess objEmployee = new BranchNamess();
            objEmployee.BranchNameTop = ds.Tables[0].Rows[0]["BrancName"].ToString();
            objEmployee.IDs = "1";

            if (CivilIDEx != Branch)
            {
                return objEmployee;
            }
            else
            {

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
            }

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
        public static dynamic GetJustpatientsName(int fileNo, string Branch)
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
                v.fileNo = dr["FILE_NO"].ToString();
                v.name_en = dr["NAME"].ToString();

                vp.Add(v);

            }

            return vp;

        }





        [WebMethod(true)]
        public static void InsertAppointment(string dt, int FileNo, int Doctor, int ApptStatus, int ApptType, int Duration, int Branch, string RegNotes, string createdby, string DCreatedate, int ApptPurpose, string DocRequest, string CallStatus, string Bleaching, string Implant, string PinkingGum, string P_type)
        {
            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;


            try
            {

                conn.Open();
               // string ConvertDateToTime = Convert.ToDateTime(dt).ToString("h:mm tt", CultureInfo.InvariantCulture);

                var result = dt; // Whatever your variable is
                string[] Separate = result.Split(' ');
                string desiredDate = Separate[1];
                string ConvertDateToTime = desiredDate + " PM";

                //  DataSet ds = new DataSet();
                DataTable ds = new DataTable();
                OracleCommand cmd = new OracleCommand();
                OracleDataAdapter adap = new OracleDataAdapter(cmd);
                cmd.Connection = conn; //database connection
                cmd.CommandText = "SP_CheckAppInsert"; //  Stored procedure name
                cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
                cmd.Parameters.Add("P_Date", OracleDbType.Varchar2).Value = dt;
                cmd.Parameters.Add("P_DoctorID", OracleDbType.Int32).Value = Doctor;
                cmd.Parameters.Add("P_branch", OracleDbType.Int32).Value = Branch;
                cmd.Parameters.Add("CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
                adap.Fill(ds);

                if (ds.Rows.Count > 0)
                {
                    var AppDate = Convert.ToDateTime(ds.Rows[0]["APPT_DATE"]).ToString("dd/MM/yyyy hh:mm tt").Any();
                    var DocID = ds.Rows[0]["EMP_ID"].ToString().Any();

                    if (AppDate && DocID)
                    {
                        return;
                    }
                }

                else if (ConvertDateToTime == "11:00 PM" && Duration > 60)
                {

                    DataSet1TableAdapters.QueriesTableAdapter Qu = new DataSet1TableAdapters.QueriesTableAdapter();
                    var APPTSEQ = Qu.GetMaxAppointmentNo().ToString();

                    OracleCommand INSERTAppt1 = new OracleCommand("INSERT INTO APPOINTMENT (APPT_DATE,PF_SEQ,EMP_ID,STATUS,REGISTERED_WAY,DURATION,APPT_SEQ,BRANCH_NO,REGISTRATION_NOTE,CREATED_BY,CREATED_DATE,APPT_NATURE,DOC_REQUESTED,CALL_STATUS,BL_DEVICE_ID,IM_DEVICE_ID,PR_DEVICE_ID,P_TYPE) VALUES (to_date('" + dt + "','DD/MM/YYYY HH:MI AM'),'"
                        + FileNo + "','"
                        + Doctor + "','"
                        + ApptStatus + "','"
                        + ApptType + "','"
                        + 60 + "','"
                        + APPTSEQ + "','"
                        + Branch + "','"
                        + RegNotes + "','"
                        + createdby + "',to_date('" + DCreatedate + "', 'DD/MM/YYYY HH:MI AM'),'"
                        + ApptPurpose + "','"
                        + DocRequest + "','"
                        + CallStatus + "','"
                        + Bleaching + "','"
                        + Implant + "','"
                        + PinkingGum + "','" + P_type + "' )");
                    INSERTAppt1.Connection = conn;
                    INSERTAppt1.CommandType = CommandType.Text;
                    INSERTAppt1.ExecuteNonQuery();


                    var APPTSEQa = Qu.GetMaxAppointmentNo().ToString();
                    var currentDate = Convert.ToDateTime(DateTime.ParseExact(dt, "dd/MM/yyyy hh:mm tt", null).AddHours(1)).ToString("dd/MM/yyyy hh:mm tt", CultureInfo.InvariantCulture);

                    OracleCommand INSERTAppt2 = new OracleCommand("INSERT INTO APPOINTMENT (APPT_DATE,PF_SEQ,EMP_ID,STATUS,REGISTERED_WAY,DURATION,APPT_SEQ,BRANCH_NO,REGISTRATION_NOTE,CREATED_BY,CREATED_DATE,APPT_NATURE,DOC_REQUESTED,CALL_STATUS,BL_DEVICE_ID,IM_DEVICE_ID,PR_DEVICE_ID,P_TYPE) VALUES (to_date('" + currentDate + "','DD/MM/YYYY HH:MI AM'),'"
                       + FileNo + "','"
                       + Doctor + "','"
                       + ApptStatus + "','"
                       + ApptType + "','"
                       + (Duration - 60) + "','"
                       + APPTSEQa + "','"
                       + Branch + "','"
                       + RegNotes + "','"
                       + createdby + "',to_date('" + DCreatedate + "', 'DD/MM/YYYY HH:MI AM'),'"
                       + ApptPurpose + "','"
                       + DocRequest + "','"
                       + CallStatus + "','"
                       + Bleaching + "','"
                       + Implant + "','"
                       + PinkingGum + "','" + P_type + "' )");
                    INSERTAppt2.Connection = conn;
                    INSERTAppt2.CommandType = CommandType.Text;
                    INSERTAppt2.ExecuteNonQuery();
                }

                else if (ConvertDateToTime == "11:15 PM" && Duration > 45)
                {

                    DataSet1TableAdapters.QueriesTableAdapter Qu = new DataSet1TableAdapters.QueriesTableAdapter();
                    var APPTSEQaa = Qu.GetMaxAppointmentNo().ToString();



                    OracleCommand INSERTAppt3 = new OracleCommand("INSERT INTO APPOINTMENT (APPT_DATE,PF_SEQ,EMP_ID,STATUS,REGISTERED_WAY,DURATION,APPT_SEQ,BRANCH_NO,REGISTRATION_NOTE,CREATED_BY,CREATED_DATE,APPT_NATURE,DOC_REQUESTED,CALL_STATUS,BL_DEVICE_ID,IM_DEVICE_ID,PR_DEVICE_ID,P_TYPE) VALUES (to_date('" + dt + "','DD/MM/YYYY HH:MI AM'),'"
                        + FileNo + "','"
                        + Doctor + "','"
                        + ApptStatus + "','"
                        + ApptType + "','"
                        + 45 + "','"
                        + APPTSEQaa + "','"
                        + Branch + "','"
                        + RegNotes + "','"
                        + createdby + "',to_date('" + DCreatedate + "', 'DD/MM/YYYY HH:MI AM'),'"
                        + ApptPurpose + "','"
                        + DocRequest + "','"
                        + CallStatus + "','"
                        + Bleaching + "','"
                        + Implant + "','"
                        + PinkingGum + "','" + P_type + "' )");
                    INSERTAppt3.Connection = conn;
                    INSERTAppt3.CommandType = CommandType.Text;
                    INSERTAppt3.ExecuteNonQuery();


                    var APPTSEQaaa = Qu.GetMaxAppointmentNo().ToString();
                    var currentDate = Convert.ToDateTime(DateTime.ParseExact(dt, "dd/MM/yyyy hh:mm tt", null).AddMinutes(45)).ToString("dd/MM/yyyy hh:mm tt", CultureInfo.InvariantCulture);

                    OracleCommand INSERTAppt4 = new OracleCommand("INSERT INTO APPOINTMENT (APPT_DATE,PF_SEQ,EMP_ID,STATUS,REGISTERED_WAY,DURATION,APPT_SEQ,BRANCH_NO,REGISTRATION_NOTE,CREATED_BY,CREATED_DATE,APPT_NATURE,DOC_REQUESTED,CALL_STATUS,BL_DEVICE_ID,IM_DEVICE_ID,PR_DEVICE_ID,P_TYPE) VALUES (to_date('" + currentDate + "','DD/MM/YYYY HH:MI AM'),'"
                       + FileNo + "','"
                       + Doctor + "','"
                       + ApptStatus + "','"
                       + ApptType + "','"
                       + (Duration - 45) + "','"
                       + APPTSEQaaa + "','"
                       + Branch + "','"
                       + RegNotes + "','"
                       + createdby + "',to_date('" + DCreatedate + "', 'DD/MM/YYYY HH:MI AM'),'"
                       + ApptPurpose + "','"
                       + DocRequest + "','"
                       + CallStatus + "','"
                       + Bleaching + "','"
                       + Implant + "','"
                       + PinkingGum + "','" + P_type + "' )");
                    INSERTAppt4.Connection = conn;
                    INSERTAppt4.CommandType = CommandType.Text;
                    INSERTAppt4.ExecuteNonQuery();
                }

                else if (ConvertDateToTime == "11:30 PM" && Duration > 30)
                {

                    DataSet1TableAdapters.QueriesTableAdapter Qu = new DataSet1TableAdapters.QueriesTableAdapter();
                    var APPTSEQaaaa = Qu.GetMaxAppointmentNo().ToString();



                    OracleCommand INSERTAppt5 = new OracleCommand("INSERT INTO APPOINTMENT (APPT_DATE,PF_SEQ,EMP_ID,STATUS,REGISTERED_WAY,DURATION,APPT_SEQ,BRANCH_NO,REGISTRATION_NOTE,CREATED_BY,CREATED_DATE,APPT_NATURE,DOC_REQUESTED,CALL_STATUS,BL_DEVICE_ID,IM_DEVICE_ID,PR_DEVICE_ID,P_TYPE) VALUES (to_date('" + dt + "','DD/MM/YYYY HH:MI AM'),'"
                        + FileNo + "','"
                        + Doctor + "','"
                        + ApptStatus + "','"
                        + ApptType + "','"
                        + 30 + "','"
                        + APPTSEQaaaa + "','"
                        + Branch + "','"
                        + RegNotes + "','"
                        + createdby + "',to_date('" + DCreatedate + "', 'DD/MM/YYYY HH:MI AM'),'"
                        + ApptPurpose + "','"
                        + DocRequest + "','"
                        + CallStatus + "','"
                        + Bleaching + "','"
                        + Implant + "','"
                        + PinkingGum + "','" + P_type + "' )");
                    INSERTAppt5.Connection = conn;
                    INSERTAppt5.CommandType = CommandType.Text;
                    INSERTAppt5.ExecuteNonQuery();


                    var APPTSEQaaaaa = Qu.GetMaxAppointmentNo().ToString();
                    var currentDate = Convert.ToDateTime(DateTime.ParseExact(dt, "dd/MM/yyyy hh:mm tt", null).AddMinutes(30)).ToString("dd/MM/yyyy hh:mm tt", CultureInfo.InvariantCulture);

                    OracleCommand INSERTAppt6 = new OracleCommand("INSERT INTO APPOINTMENT (APPT_DATE,PF_SEQ,EMP_ID,STATUS,REGISTERED_WAY,DURATION,APPT_SEQ,BRANCH_NO,REGISTRATION_NOTE,CREATED_BY,CREATED_DATE,APPT_NATURE,DOC_REQUESTED,CALL_STATUS,BL_DEVICE_ID,IM_DEVICE_ID,PR_DEVICE_ID,P_TYPE) VALUES (to_date('" + currentDate + "','DD/MM/YYYY HH:MI AM'),'"
                       + FileNo + "','"
                       + Doctor + "','"
                       + ApptStatus + "','"
                       + ApptType + "','"
                       + (Duration - 30) + "','"
                       + APPTSEQaaaaa + "','"
                       + Branch + "','"
                       + RegNotes + "','"
                       + createdby + "',to_date('" + DCreatedate + "', 'DD/MM/YYYY HH:MI AM'),'"
                       + ApptPurpose + "','"
                       + DocRequest + "','"
                       + CallStatus + "','"
                       + Bleaching + "','"
                       + Implant + "','"
                       + PinkingGum + "','" + P_type + "' )");
                    INSERTAppt6.Connection = conn;
                    INSERTAppt6.CommandType = CommandType.Text;
                    INSERTAppt6.ExecuteNonQuery();
                }

                else if (ConvertDateToTime == "11:45 PM" && Duration > 15)
                {

                    DataSet1TableAdapters.QueriesTableAdapter Qu = new DataSet1TableAdapters.QueriesTableAdapter();
                    var APPTSEQaaaaaa = Qu.GetMaxAppointmentNo().ToString();



                    OracleCommand INSERTAppt7 = new OracleCommand("INSERT INTO APPOINTMENT (APPT_DATE,PF_SEQ,EMP_ID,STATUS,REGISTERED_WAY,DURATION,APPT_SEQ,BRANCH_NO,REGISTRATION_NOTE,CREATED_BY,CREATED_DATE,APPT_NATURE,DOC_REQUESTED,CALL_STATUS,BL_DEVICE_ID,IM_DEVICE_ID,PR_DEVICE_ID,P_TYPE) VALUES (to_date('" + dt + "','DD/MM/YYYY HH:MI AM'),'"
                        + FileNo + "','"
                        + Doctor + "','"
                        + ApptStatus + "','"
                        + ApptType + "','"
                        + 15 + "','"
                        + APPTSEQaaaaaa + "','"
                        + Branch + "','"
                        + RegNotes + "','"
                        + createdby + "',to_date('" + DCreatedate + "', 'DD/MM/YYYY HH:MI AM'),'"
                        + ApptPurpose + "','"
                        + DocRequest + "','"
                        + CallStatus + "','"
                        + Bleaching + "','"
                        + Implant + "','"
                        + PinkingGum + "','" + P_type + "' )");
                    INSERTAppt7.Connection = conn;
                    INSERTAppt7.CommandType = CommandType.Text;
                    INSERTAppt7.ExecuteNonQuery();


                    var APPTSEQaaaaaaa = Qu.GetMaxAppointmentNo().ToString();
                    var currentDate = Convert.ToDateTime(DateTime.ParseExact(dt, "dd/MM/yyyy hh:mm tt", null).AddMinutes(15)).ToString("dd/MM/yyyy hh:mm tt", CultureInfo.InvariantCulture);

                    OracleCommand INSERTAppt8 = new OracleCommand("INSERT INTO APPOINTMENT (APPT_DATE,PF_SEQ,EMP_ID,STATUS,REGISTERED_WAY,DURATION,APPT_SEQ,BRANCH_NO,REGISTRATION_NOTE,CREATED_BY,CREATED_DATE,APPT_NATURE,DOC_REQUESTED,CALL_STATUS,BL_DEVICE_ID,IM_DEVICE_ID,PR_DEVICE_ID,P_TYPE) VALUES (to_date('" + currentDate + "','DD/MM/YYYY HH:MI AM'),'"
                       + FileNo + "','"
                       + Doctor + "','"
                       + ApptStatus + "','"
                       + ApptType + "','"
                       + (Duration - 15) + "','"
                       + APPTSEQaaaaaaa + "','"
                       + Branch + "','"
                       + RegNotes + "','"
                       + createdby + "',to_date('" + DCreatedate + "', 'DD/MM/YYYY HH:MI AM'),'"
                       + ApptPurpose + "','"
                       + DocRequest + "','"
                       + CallStatus + "','"
                       + Bleaching + "','"
                       + Implant + "','"
                       + PinkingGum + "','" + P_type + "' )");
                    INSERTAppt8.Connection = conn;
                    INSERTAppt8.CommandType = CommandType.Text;
                    INSERTAppt8.ExecuteNonQuery();
                }

                else 
                {
                    DataSet1TableAdapters.QueriesTableAdapter Qu = new DataSet1TableAdapters.QueriesTableAdapter();
                    var APPTSEQ8 = Qu.GetMaxAppointmentNo().ToString();

                    OracleCommand INSERTAppt9 = new OracleCommand("INSERT INTO APPOINTMENT (APPT_DATE,PF_SEQ,EMP_ID,STATUS,REGISTERED_WAY,DURATION,APPT_SEQ,BRANCH_NO,REGISTRATION_NOTE,CREATED_BY,CREATED_DATE,APPT_NATURE,DOC_REQUESTED,CALL_STATUS,BL_DEVICE_ID,IM_DEVICE_ID,PR_DEVICE_ID,P_TYPE) VALUES (to_date('" + dt + "','DD/MM/YYYY HH:MI AM'),'"
                        + FileNo + "','"
                        + Doctor + "','"
                        + ApptStatus + "','"
                        + ApptType + "','"
                        + Duration + "','"
                        + APPTSEQ8 + "','"
                        + Branch + "','"
                        + RegNotes + "','"
                        + createdby + "',to_date('" + DCreatedate + "', 'DD/MM/YYYY HH:MI AM'),'"
                        + ApptPurpose + "','"
                        + DocRequest + "','"
                        + CallStatus + "','"
                        + Bleaching + "','"
                        + Implant + "','"
                        + PinkingGum + "','" + P_type + "' )");
                    INSERTAppt9.Connection = conn;
                    INSERTAppt9.CommandType = CommandType.Text;
                    INSERTAppt9.ExecuteNonQuery();
                }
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



        class FunAppTime
        {
            public string app_time { get; set; }
            public string duration { get; set; }
            public string app_status { get; set; }
        }

        [WebMethod(true)]
        public static dynamic CheckForDurationApptDate(string dt, int DocID, string BrID)
        {

            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;


            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_AppointmentAppTime"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("A_dt", OracleDbType.Varchar2).Value = dt;
            cmd.Parameters.Add("A_Branch", OracleDbType.Int32).Value = BrID;
            cmd.Parameters.Add("A_DocID", OracleDbType.Int32).Value = DocID;
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);


            List<FunAppTime> vp = new List<FunAppTime>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                FunAppTime v = new FunAppTime();

                v.app_time = Convert.ToDateTime(dr["APPT_DATE"]).ToString("h:mm tt", CultureInfo.InvariantCulture);
                v.duration = dr["DURATION"].ToString();
                v.app_status = dr["AppStatusId"].ToString();

                vp.Add(v);

            }
            return vp;



        }


    }
}