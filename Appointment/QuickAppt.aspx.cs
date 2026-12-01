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

namespace NEWDMS.Appointment
{
    public partial class QuickAppt : System.Web.UI.Page
    {
        public class Funsearchtxts
        {
            public string id { get; set; }
            public string fileNo { get; set; }
            public string name_en { get; set; }
            public string name_ar { get; set; }
            public string mobile { get; set; }
            public string civil { get; set; }


        }

        protected void Page_Load(object sender, EventArgs e)
        {
            this.Title = "Quick Appointment";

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
                txtcreatedby.Text = HttpContext.Current.Session["Uname"].ToString();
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

            string SessionBrsnch = HttpContext.Current.Session["UserBranch"].ToString();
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

            var CivilIDEx = ds.Tables[0].Rows[0]["BRANCH_NO"].ToString();

            BranchNamess objEmployee = new BranchNamess();
            objEmployee.BranchNameTop = ds.Tables[0].Rows[0]["BrancName"].ToString();
            objEmployee.IDs = "1";

            if (CivilIDEx != HttpContext.Current.Session["UserBranch"].ToString())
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
        public static void InsertAppointment(string dt, int FileNo, int Doctor, int ApptStatus, int ApptType, int Duration, int Branch, string RegNotes, string createdby, string DCreatedate, int ApptPurpose, string DocRequest, string CallStatus, string Bleaching, string Implant, string PinkingGum)
        {
            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;


            try
            {

                conn.Open();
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

                else
                {

                    DataSet1TableAdapters.QueriesTableAdapter Qu = new DataSet1TableAdapters.QueriesTableAdapter();
                    var APPTSEQ = Qu.GetMaxAppointmentNo().ToString();

                    OracleCommand INSERTAppt = new OracleCommand("INSERT INTO APPOINTMENT (APPT_DATE,PF_SEQ,EMP_ID,STATUS,REGISTERED_WAY,DURATION,APPT_SEQ,BRANCH_NO,REGISTRATION_NOTE,CREATED_BY,CREATED_DATE,APPT_NATURE,DOC_REQUESTED,CALL_STATUS,BL_DEVICE_ID,IM_DEVICE_ID,PR_DEVICE_ID) VALUES (to_date('" + dt + "','DD/MM/YYYY HH:MI AM'),'"
                        + FileNo + "','"
                        + Doctor + "','"
                        + ApptStatus + "','"
                        + ApptType + "','"
                        + Duration + "','"
                        + APPTSEQ + "','"
                        + Branch + "','"
                        + RegNotes + "','"
                        + createdby + "',to_date('" + DCreatedate + "', 'DD/MM/YYYY HH:MI AM'),'"
                        + ApptPurpose + "','"
                        + DocRequest + "','"
                        + CallStatus + "','"
                        + Bleaching + "','"
                        + Implant + "','"
                        + PinkingGum + "' )");
                    INSERTAppt.Connection = conn;
                    INSERTAppt.CommandType = CommandType.Text;
                    INSERTAppt.ExecuteNonQuery();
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


    }
}