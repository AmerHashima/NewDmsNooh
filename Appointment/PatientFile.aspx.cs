//using MySql.Data.MySqlClient;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI.WebControls;




namespace NEWDMS.Appointment
{
    public class FunPatient
    {
        public string ID { get; set; }
        public string fileNo { get; set; }
        public string name_en { get; set; }
        public string name_ar { get; set; }
        public string civilid { get; set; }
        public string datemasked { get; set; }
        public string txtmob1 { get; set; }
        public string txtmob2 { get; set; }
        public string dropnationality { get; set; }
        public string dropbranch { get; set; }
        public string dropdoctor { get; set; }
        public string dropState { get; set; }
        public string dropArea { get; set; }
        public string txtnote { get; set; }
        public string txtfilenodate { get; set; }
        public string dropsource { get; set; }
        public string Gender { get; set; }
        public string dropmaritalstatus { get; set; }
        public string dropempmarket { get; set; }
        public string FreeOP { get; set; }
        public string OpenFileWay { get; set; }
        public string DropBloodType { get; set; }
        public string txtcreatedby { get; set; }
        public string txtcreatedate { get; set; }
        public string txtupdateby { get; set; }
        public string txtupdatedate { get; set; }
        public string dropempmarketID { get; set; }

        public string HOSPITALIN { get; set; }
        public string ALLERGICMEDICNE { get; set; }
        public string BLOODDISEASE { get; set; }
        public string IS_HEARTDISEASE { get; set; }
        public string IS_KIDNEYPROBLEM { get; set; }
        public string IS_LIVERPROBLEM { get; set; }
        public string IS_LUNGPROBLEMS { get; set; }
        public string ISASTHAMA { get; set; }
        public string ISDIABTIC { get; set; }
        public string IS_PROLONGEDBLEEDING { get; set; }
        public string IS_HIGH_BLOODPRESSURE { get; set; }
        public string IS_HIGH_BLOODPRESSUREMEDCINE { get; set; }
        public string IS_PREGNANT { get; set; }
        public string Ortho { get; set; }
    }

  


public partial class PatientFile : System.Web.UI.Page
{




    public class GetAll_TM_Data
    {

        public string empId { get; set; }
        public string EMPNAME { get; set; }



    }
    ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];

    //  ConnectionStringSettings Online = ConfigurationManager.ConnectionStrings["OnlineData"];

    DataSet1TableAdapters.QueriesTableAdapter Qu = new DataSet1TableAdapters.QueriesTableAdapter();

    protected void Page_Load(object sender, EventArgs e)
    {
        this.Title = "Patient File";

        var g_IsLoggedIn = Session["Uname"] == null ? false : true;

        if (!g_IsLoggedIn)
        {
            Response.Redirect("/Login.aspx", true);
        }



        if (!Page.IsPostBack)
        {
            txtfileno.Text = Qu.GetMAXPatientFileNo().ToString();
            BindDropSources();
            BindDropNation();
            DAllDoctors();
            BindKuwaitArea();
            BindKuwaitStates();
            BindBranches();
            txtcreatedby.Text = HttpContext.Current.Session["NAME_Emp"].ToString();
            txtcreatedate.Text = DateTime.Now.ToString("dd/MM/yyyy");
            txtfilenodate.Text = DateTime.Now.ToString("dd/MM/yyyy");
        }
    }



    //protected void dropregion_SelectedIndexChanged(object sender, EventArgs e)
    //{
    //    BindKuwaitAreaHidArea();
    //    BindKuwaitStates();
    //}


    [WebMethod(true)]
    public static dynamic GetBranchEdit(int dropbranch)
    {
        DataSet1TableAdapters.BRANCHESTableAdapter da = new DataSet1TableAdapters.BRANCHESTableAdapter();

        var BRANCH_NAMEById = da.GetAllBranche().Where(a => a.BRANCH_NO == dropbranch).Select(p => new
        {
            ID = p.BRANCH_NO,
            BRANCHNAME = p.BRANCH_NAME,

        });
        return BRANCH_NAMEById;
    }


    private void BindBranches()
    {
        DataSet1TableAdapters.BRANCHESTableAdapter da = new DataSet1TableAdapters.BRANCHESTableAdapter();


        if (HttpContext.Current.Session["ALLBRANCH"].ToString() == "Y")
        {
            dropbranch.DataSource = da.GetAllBranche().Where(a => a.REAL_BRANCH == "Y").OrderBy(a => a.BRANCH_NO);
            dropbranch.DataTextField = "BRANCH_NAME";
            dropbranch.DataValueField = "BRANCH_NO";
            dropbranch.DataBind();
        }
        else
        {
            dropbranch.DataSource = da.GetAllBranche().Where(a => a.REAL_BRANCH == "Y" && a.BRANCH_NO == int.Parse(HttpContext.Current.Session["UserBranch"].ToString()));
            dropbranch.DataTextField = "BRANCH_NAME";
            dropbranch.DataValueField = "BRANCH_NO";
            dropbranch.DataBind();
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
        cmd.Parameters.Add("P_Branch", OracleDbType.Int32).Value = int.Parse(HttpContext.Current.Session["UserBranch"].ToString());
        cmd.Parameters.Add("CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
        adap.Fill(ds);


        dropdoctor.DataSource = ds;
        dropdoctor.DataTextField = "EMP_NAME_AR";
        dropdoctor.DataValueField = "EMP_ID";
        dropdoctor.DataBind();
        dropdoctor.Items.Insert(0, new ListItem("", ""));


    }


    private void BindDropSources()
    {
        DataSet1TableAdapters.LOOKUP_CODETableAdapter da = new DataSet1TableAdapters.LOOKUP_CODETableAdapter();

        dropsource.DataSource = da.GetAllLookups().Where(a => a.LOOKUP_TYPE_ID == 5);
        dropsource.DataTextField = "LOOKUP_DESC";
        dropsource.DataValueField = "LOOKUP_CODE";
        dropsource.DataBind();
        dropsource.Items.Insert(0, new ListItem(" ", ""));
    }


    private void BindKuwaitStates()
    {
        DataSet1TableAdapters.KUWAIT_STATESTableAdapter da = new DataSet1TableAdapters.KUWAIT_STATESTableAdapter();

        dropState.DataSource = da.GetKuwaitStates();
        dropState.DataTextField = "STATE_NAME";
        dropState.DataValueField = "STATE_CODE";
        dropState.DataBind();
        //dropState.Items.Insert(0, new ListItem(" ", ""));
    }


    private void BindKuwaitArea()
    {
        DataSet1TableAdapters.KUWAIT_AREASTableAdapter da = new DataSet1TableAdapters.KUWAIT_AREASTableAdapter();

        dropArea.DataSource = da.GetKuwaitArea();
        dropArea.DataTextField = "AREA_NAME";
        dropArea.DataValueField = "AREA_CODE";
        dropArea.DataBind();
        dropArea.Items.Insert(0, new ListItem(" ", ""));
    }

    //private void BindKuwaitAreaHidArea()
    //{
    //    DataSet1TableAdapters.KUWAIT_AREASTableAdapter da = new DataSet1TableAdapters.KUWAIT_AREASTableAdapter();

    //    HidArea.DataSource = da.GetKuwaitArea().Where(a=> a.AREA_CODE == int.Parse(dropArea.SelectedValue));
    //    HidArea.DataTextField = "AREA_NAME";
    //    HidArea.DataValueField = "AREA_STATE";
    //    HidArea.DataBind();
    //   // HidArea.Items.Insert(0, new ListItem(" ", ""));
    //}



    private void BindDropNation()
    {
        DataSet1TableAdapters.LOOKUP_CODETableAdapter da = new DataSet1TableAdapters.LOOKUP_CODETableAdapter();

        DropNationality.DataSource = da.GetAllLookups().Where(a => a.LOOKUP_TYPE_ID == 1).OrderBy(a => a.LOOKUP_CODE_ID);
        DropNationality.DataTextField = "LOOKUP_DESC";
        DropNationality.DataValueField = "LOOKUP_CODE";
        DropNationality.DataBind();
        DropNationality.Items.Insert(0, new ListItem("", " "));
    }


    private bool CivilIDExist(string civil_id)
    {


        ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
        OracleConnection conn = new OracleConnection();
        conn.ConnectionString = connectionStringSettings.ConnectionString;

        DataTable ds = new DataTable();
        OracleCommand cmd = new OracleCommand();
        OracleDataAdapter adap = new OracleDataAdapter(cmd);
        cmd.Connection = conn; //database connection
        cmd.CommandText = "SP_CheckCivilID"; //  Stored procedure name
        cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
        cmd.Parameters.Add("P_civilID", OracleDbType.Varchar2).Value = civil_id;
        cmd.Parameters.Add("CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
        adap.Fill(ds);


        if (ds.Rows.Count > 0)
        {
            var CivilIDEx = ds.Rows[0]["CIVIL_ID"].ToString().Any();

            if (CivilIDEx)
                return true;
        }
        return false;

    }


    [WebMethod(true)]
    public static dynamic CheckMobileExist(string mobile)
    {

        ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
        OracleConnection conn = new OracleConnection();
        conn.ConnectionString = connectionStringSettings.ConnectionString;

        DataTable ds = new DataTable();
        OracleCommand cmd = new OracleCommand();
        OracleDataAdapter adap = new OracleDataAdapter(cmd);
        cmd.Connection = conn; //database connection
        cmd.CommandText = "SP_CheckMobileExist"; //  Stored procedure name
        cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
        cmd.Parameters.Add("P_PHONE", OracleDbType.Varchar2).Value = mobile;
        cmd.Parameters.Add("CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
        adap.Fill(ds);


        if (ds.Rows.Count > 0)
        {
            var CivilIDEx = ds.Rows[0]["PHONE_NUM"].ToString().Any();

            if (CivilIDEx)
            {
                return "1";
            }

        }

        return "-1";



    }



    [WebMethod(true)]
    public static dynamic CheckMobileExistgetEmp(string mobile)
    {
        ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
        OracleConnection conn = new OracleConnection();
        conn.ConnectionString = connectionStringSettings.ConnectionString;


        DataSet ds = new DataSet();
        OracleCommand cmd = new OracleCommand();
        OracleDataAdapter adap = new OracleDataAdapter(cmd);
        cmd.Connection = conn; //database connection
        cmd.CommandText = "SP_CheckMobileExist2"; //  Stored procedure name
        cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc

        cmd.Parameters.Add("P_PHONE", OracleDbType.Varchar2).Value = mobile;
        cmd.Parameters.Add("CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
        adap.Fill(ds);

        List<GetAll_TM_Data> vp = new List<GetAll_TM_Data>();

        foreach (DataRow dr in ds.Tables[0].Rows)
        {
            GetAll_TM_Data v = new GetAll_TM_Data();
            v.empId = dr["TEMP_ID"].ToString();
            v.EMPNAME = dr["EMP_NAME_AR"].ToString();
            vp.Add(v);
        }
        return vp;



    }

    protected void SaveMajorities_Click(object sender, EventArgs e)
    {
        OracleConnection conn = new OracleConnection();
        conn.ConnectionString = connectionStringSettings.ConnectionString;
        try
        {

            conn.Open();

            if (CivilIDExist(txtcivilid.Text))
            {
                if (txtcivilid.Text == "0" || txtcivilid.Text == "00" || txtcivilid.Text == "000" || txtcivilid.Text == "0000" || txtcivilid.Text == "00000")
                {

                }
                else
                {
                    WebHelper.ShowMSG(Page, "الرقم المدنى هذا موجود بالفعل", "This Civil ID is already existed", 2);
                    return;
                }

            }

            //  OnlineInsert();
            DateTime filenoDate = WebHelper.DateFormat(txtfilenodate.Text);
            DateTime BirthDay = WebHelper.DateFormat(datemasked.Text);
            DateTime createdate = WebHelper.DateFormat(txtcreatedate.Text);

            var FileNo = Qu.GetMAXPatientFileNo().ToString();

            OracleCommand INSERTVisit = new OracleCommand("INSERT INTO PATIENT_FILE (PF_SEQ,BRANCH_NO,FILE_NO,NAME,FILE_DATE,CIVIL_ID,NOTE,PATIENT_MOBILE,GENDER,NATIONALITY,NAME_AR,BIRTH_DATE,MARITAL_STATUS,COURSE,PATIENT_MOBILE2,CREATED_BY,CREATED_DATE,STATE,AREA,BY_PHONE,DEF_DOC,PATIENT_EMAIL,HOSPITAL_IN,ALLERGIC_MEDICNE,BLOOD_DISEASE,IS_HEART_DISEASE,IS_KIDNEY_PROBLEM,IS_LIVER_PROBLEM,IS_LUNG_PROBLEMS,IS_ASTHAMA,IS_DIABTIC,IS_PROLONGED_BLEEDING,IS_HIGH_BLOOD_PRESSURE,IS_HIGH_BLOOD_PRESSURE_MEDCINE,IS_PREGNANT) VALUES ('"
                + FileNo + "','"
                + dropbranch.SelectedValue + "','"
                + FileNo + "','"
                + en_name.Text + "','"
                + filenoDate.ToString("dd-MMM-yyyy") + "','"
                + txtcivilid.Text + "','"
                + txtnote.Text + "','"
                + txtmob1.Text + "','"
                + dropgender.SelectedValue + "','"
                + DropNationality.SelectedValue + "','"
                + ar_name.Text + "','"
                + BirthDay.ToString("dd-MMM-yyyy") + "','"
                + dropmaritalstatus.SelectedValue + "','"
                + dropsource.SelectedValue + "','"
                + txtmob2.Text + "','"
                + txtcreatedby.Text + "',to_date('" + createdate + "', 'MM/DD/YYYY hh:mi:ss am'),'"
                + dropState.SelectedValue + "','"
                + dropArea.SelectedValue + "','"
                + OpenFileWay.SelectedValue + "','"
                + dropdoctor.SelectedValue + "','"
                + DropDownOrtho.SelectedValue + "','"
                + R1s.SelectedValue + "','"
                + R7s.SelectedValue + "','"
                + R10s.SelectedValue + "','"
                + R2s.SelectedValue + "','"
                + R3s.SelectedValue + "','"
                + R4s.SelectedValue + "','"
                + R5s.SelectedValue + "','"
                + R6s.SelectedValue + "','"
                + R8s.SelectedValue + "','"
                + R9s.SelectedValue + "','"
                + R11s.SelectedValue + "','"
                + R12s.SelectedValue + "','"
                + R13s.SelectedValue + "' )");

            INSERTVisit.Connection = conn;
            INSERTVisit.CommandType = CommandType.Text;
            INSERTVisit.ExecuteNonQuery();

            WebHelper.ShowMSG(this, "تم الحفظ بنجاح", "Data Saved Successfully", 1);
            Page.ClientScript.RegisterStartupScript(this.GetType(), "close", "<script language=javascript>window.GetPatientNameByName();</script>");
            //  Response.Write("<script>opener.GetPatientNameByMobile();</script>");




            //   Clear();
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



    [WebMethod(true)]
    public static void EditPatien(int id, string FreeOpenFile, string OpenFileWay, string name_ar, string name_en, string txtcivilid, string brithDay, string dropnationality, string dropgender, string mobile1, string mobile2, string dropmaritalstatus, string dropsource, string dropempmarket, string DropBloodType, string dropState, string dropArea, string note, string R1, string R7, string R10, string R2, string R3, string R4, string R5, string R6, string R8, string R9, string R11, string R12, string R13, string Ortho)
    {
        ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
        OracleConnection conn = new OracleConnection();
        conn.ConnectionString = connectionStringSettings.ConnectionString;

        try
        {

            conn.Open();
            DateTime myDateTime = DateTime.Now;
            OracleCommand UpdateBranch = new OracleCommand("UPDATE PATIENT_FILE SET FREE_OP = '" + FreeOpenFile + "',BY_PHONE='" + OpenFileWay + "',NAME_AR ='" + name_ar + "',NAME = '" + name_en + "' ,CIVIL_ID='" + txtcivilid + "',NATIONALITY='" + dropnationality + "',GENDER='" + dropgender + "',PATIENT_MOBILE='" + mobile1 + "',PATIENT_MOBILE2='" + mobile2 + "',MARITAL_STATUS='" + dropmaritalstatus + "',COURSE='" + dropsource + "',TEMP_ID='" + dropempmarket + "',BLOODTYPE='" + DropBloodType + "',STATE='" + dropState + "',AREA='" + dropArea + "',NOTE='" + note + "',UPDATED_BY='" + HttpContext.Current.Session["NAME_Emp"].ToString() + "',UPDATED_DATE=to_date('" + myDateTime + "', 'MM/DD/YYYY hh:mi:ss am'),HOSPITAL_IN = '" + R1 + "' ,ALLERGIC_MEDICNE = '" + R7 + "',BLOOD_DISEASE='" + R10 + "',IS_HEART_DISEASE = '" + R2 + "',IS_KIDNEY_PROBLEM= '" + R3 + "',IS_LIVER_PROBLEM= '" + R4 + "',IS_LUNG_PROBLEMS='" + R5 + "',IS_ASTHAMA='" + R6 + "',IS_DIABTIC='" + R8 + "',IS_PROLONGED_BLEEDING='" + R9 + "',IS_HIGH_BLOOD_PRESSURE='" + R11 + "',IS_HIGH_BLOOD_PRESSURE_MEDCINE='" + R12 + "',IS_PREGNANT='" + R13 + "',PATIENT_EMAIL='" + Ortho + "'     WHERE PF_SEQ = '" + id + "'  ", conn);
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



    [WebMethod(true)]
    public static dynamic GetPatientNameByFileNo(int fileNo)
    {

        ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
        OracleConnection conn = new OracleConnection();
        conn.ConnectionString = connectionStringSettings.ConnectionString;


        //  DateTime date = WebHelper.DateFormat(dt);

        DataSet ds = new DataSet();
        OracleCommand cmd = new OracleCommand();
        OracleDataAdapter adap = new OracleDataAdapter(cmd);
        cmd.Connection = conn; //database connection
        cmd.CommandText = "SP_GetPatientByFileNo"; //  Stored procedure name
        cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
        cmd.Parameters.Add("P_fileNo", OracleDbType.Int32).Value = fileNo;
        cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
        adap.Fill(ds);

        List<FunPatient> vp = new List<FunPatient>();

        foreach (DataRow dr in ds.Tables[0].Rows)
        {
            FunPatient v = new FunPatient();
            v.ID = dr["PF_SEQ"].ToString();
            v.fileNo = dr["FILE_NO"].ToString();
            v.name_en = dr["NAME"].ToString();
            v.name_ar = dr["NAME_AR"].ToString();
            v.civilid = dr["CIVIL_ID"].ToString();
            v.datemasked = Convert.ToDateTime(dr["BIRTH_DATE"]).ToString("dd/MM/yyyy");
            v.txtmob1 = dr["PATIENT_MOBILE"].ToString();
            v.txtmob2 = dr["PATIENT_MOBILE2"].ToString();
            v.dropnationality = dr["NATIONALITY"].ToString();
            v.dropbranch = dr["BRANCH_NO"].ToString();
            v.dropdoctor = dr["DEF_DOC"].ToString();
            v.dropState = dr["STATE"].ToString();
            v.dropArea = dr["AREA"].ToString();
            v.txtnote = dr["NOTE"].ToString();
            v.txtfilenodate = Convert.ToDateTime(dr["FILE_DATE"]).ToString("dd/MM/yyyy");
            v.dropsource = dr["COURSE"].ToString();
            v.Gender = dr["GENDER"].ToString();
            v.dropmaritalstatus = dr["MARITAL_STATUS"].ToString();
            v.dropempmarket = dr["TEMPNAME"].ToString();
            v.dropempmarketID = dr["TEMP_ID"].ToString();
            v.FreeOP = dr["FREE_OP"].ToString();
            v.OpenFileWay = dr["BY_PHONE"].ToString();
            v.DropBloodType = dr["BLOODTYPE"].ToString();
            v.txtcreatedby = dr["CREATED_BY"].ToString();
            v.txtcreatedate = Convert.ToDateTime(dr["CREATED_DATE"]).ToString("dd/MM/yyyy");
            v.txtupdateby = dr["UPDATED_BY"].ToString();
            v.txtupdatedate = dr["UPDATED_DATE"].ToString() == "" ? "" : Convert.ToDateTime(dr["UPDATED_DATE"]).ToString("dd/MM/yyyy hh:mm tt");

            v.HOSPITALIN = dr["HOSPITAL_IN"].ToString();
            v.ALLERGICMEDICNE = dr["ALLERGIC_MEDICNE"].ToString();
            v.BLOODDISEASE = dr["BLOOD_DISEASE"].ToString();
            v.IS_HEARTDISEASE = dr["IS_HEART_DISEASE"].ToString();
            v.IS_KIDNEYPROBLEM = dr["IS_KIDNEY_PROBLEM"].ToString();
            v.IS_LIVERPROBLEM = dr["IS_LIVER_PROBLEM"].ToString();
            v.IS_LUNGPROBLEMS = dr["IS_LUNG_PROBLEMS"].ToString();
            v.ISASTHAMA = dr["IS_ASTHAMA"].ToString();
            v.ISDIABTIC = dr["IS_DIABTIC"].ToString();
            v.IS_PROLONGEDBLEEDING = dr["IS_PROLONGED_BLEEDING"].ToString();
            v.IS_HIGH_BLOODPRESSURE = dr["IS_HIGH_BLOOD_PRESSURE"].ToString();
            v.IS_HIGH_BLOODPRESSUREMEDCINE = dr["IS_HIGH_BLOOD_PRESSURE_MEDCINE"].ToString();
            v.IS_PREGNANT = dr["IS_PREGNANT"].ToString();
            v.Ortho = dr["PATIENT_EMAIL"].ToString();
            vp.Add(v);


        }

        return vp;


    }


    [WebMethod(true)]
    public static dynamic GetPatientNameByMobile(string mob1)
    {

        ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
        OracleConnection conn = new OracleConnection();
        conn.ConnectionString = connectionStringSettings.ConnectionString;


        //  DateTime date = WebHelper.DateFormat(dt);

        DataSet ds = new DataSet();
        OracleCommand cmd = new OracleCommand();
        OracleDataAdapter adap = new OracleDataAdapter(cmd);
        cmd.Connection = conn; //database connection
        cmd.CommandText = "SP_GetPatientByMobile"; //  Stored procedure name
        cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
        cmd.Parameters.Add("P_mob1", OracleDbType.Varchar2).Value = mob1;
        cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
        adap.Fill(ds);

        List<FunPatient> vp = new List<FunPatient>();

        foreach (DataRow dr in ds.Tables[0].Rows)
        {
            FunPatient v = new FunPatient();
            v.ID = dr["PF_SEQ"].ToString();
            v.fileNo = dr["FILE_NO"].ToString();
            v.name_en = dr["NAME"].ToString();
            v.name_ar = dr["NAME_AR"].ToString();
            v.civilid = dr["CIVIL_ID"].ToString();
            v.datemasked = Convert.ToDateTime(dr["BIRTH_DATE"]).ToString("dd/MM/yyyy");
            v.txtmob1 = dr["PATIENT_MOBILE"].ToString();
            v.txtmob2 = dr["PATIENT_MOBILE2"].ToString();
            v.dropnationality = dr["NATIONALITY"].ToString();
            v.dropbranch = dr["BRANCH_NO"].ToString();
            v.dropdoctor = dr["DEF_DOC"].ToString();
            v.dropState = dr["STATE"].ToString();
            v.dropArea = dr["AREA"].ToString();
            v.txtnote = dr["NOTE"].ToString();
            v.txtfilenodate = Convert.ToDateTime(dr["FILE_DATE"]).ToString("dd/MM/yyyy");
            v.dropsource = dr["COURSE"].ToString();
            v.Gender = dr["GENDER"].ToString();
            v.dropmaritalstatus = dr["MARITAL_STATUS"].ToString();
            v.dropempmarket = dr["TEMPNAME"].ToString();
            v.dropempmarketID = dr["TEMP_ID"].ToString();
            v.FreeOP = dr["FREE_OP"].ToString();
            v.OpenFileWay = dr["BY_PHONE"].ToString();
            v.DropBloodType = dr["BLOODTYPE"].ToString();
            v.txtcreatedby = dr["CREATED_BY"].ToString();
            v.txtcreatedate = Convert.ToDateTime(dr["CREATED_DATE"]).ToString("dd/MM/yyyy");
            v.txtupdateby = dr["UPDATED_BY"].ToString();
            v.txtupdatedate = dr["UPDATED_DATE"].ToString() == "" ? "" : Convert.ToDateTime(dr["UPDATED_DATE"]).ToString("dd/MM/yyyy hh:mm tt");

            v.HOSPITALIN = dr["HOSPITAL_IN"].ToString();
            v.ALLERGICMEDICNE = dr["ALLERGIC_MEDICNE"].ToString();
            v.BLOODDISEASE = dr["BLOOD_DISEASE"].ToString();
            v.IS_HEARTDISEASE = dr["IS_HEART_DISEASE"].ToString();
            v.IS_KIDNEYPROBLEM = dr["IS_KIDNEY_PROBLEM"].ToString();
            v.IS_LIVERPROBLEM = dr["IS_LIVER_PROBLEM"].ToString();
            v.IS_LUNGPROBLEMS = dr["IS_LUNG_PROBLEMS"].ToString();
            v.ISASTHAMA = dr["IS_ASTHAMA"].ToString();
            v.ISDIABTIC = dr["IS_DIABTIC"].ToString();
            v.IS_PROLONGEDBLEEDING = dr["IS_PROLONGED_BLEEDING"].ToString();
            v.IS_HIGH_BLOODPRESSURE = dr["IS_HIGH_BLOOD_PRESSURE"].ToString();
            v.IS_HIGH_BLOODPRESSUREMEDCINE = dr["IS_HIGH_BLOOD_PRESSURE_MEDCINE"].ToString();
            v.IS_PREGNANT = dr["IS_PREGNANT"].ToString();
            v.Ortho = dr["PATIENT_EMAIL"].ToString();

            vp.Add(v);


        }

        return vp;


    }



    [WebMethod(true)]
    public static dynamic GetPatientNameByCivilID(string civilID)
    {


        ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
        OracleConnection conn = new OracleConnection();
        conn.ConnectionString = connectionStringSettings.ConnectionString;


        DataSet ds = new DataSet();
        OracleCommand cmd = new OracleCommand();
        OracleDataAdapter adap = new OracleDataAdapter(cmd);
        cmd.Connection = conn; //database connection
        cmd.CommandText = "SP_SearchPatientcivilID"; //  Stored procedure name
        cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
        cmd.Parameters.Add("P_civilID", OracleDbType.Varchar2).Value = civilID;
        cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
        adap.Fill(ds);

        List<FunPatient> vp = new List<FunPatient>();

        foreach (DataRow dr in ds.Tables[0].Rows)
        {
            FunPatient v = new FunPatient();
            v.ID = dr["PF_SEQ"].ToString();
            v.fileNo = dr["FILE_NO"].ToString();
            v.name_en = dr["NAME"].ToString();
            v.name_ar = dr["NAME_AR"].ToString();
            v.civilid = dr["CIVIL_ID"].ToString();
            v.datemasked = Convert.ToDateTime(dr["BIRTH_DATE"]).ToString("dd/MM/yyyy");
            v.txtmob1 = dr["PATIENT_MOBILE"].ToString();
            v.txtmob2 = dr["PATIENT_MOBILE2"].ToString();
            v.dropnationality = dr["NATIONALITY"].ToString();
            v.dropbranch = dr["BRANCH_NO"].ToString();
            v.dropdoctor = dr["DEF_DOC"].ToString();
            v.dropState = dr["STATE"].ToString();
            v.dropArea = dr["AREA"].ToString();
            v.txtnote = dr["NOTE"].ToString();
            v.txtfilenodate = Convert.ToDateTime(dr["FILE_DATE"]).ToString("dd/MM/yyyy");
            v.dropsource = dr["COURSE"].ToString();
            v.Gender = dr["GENDER"].ToString();
            v.dropmaritalstatus = dr["MARITAL_STATUS"].ToString();
            v.dropempmarket = dr["TEMPNAME"].ToString();
            v.dropempmarketID = dr["TEMP_ID"].ToString();
            v.FreeOP = dr["FREE_OP"].ToString();
            v.OpenFileWay = dr["BY_PHONE"].ToString();
            v.DropBloodType = dr["BLOODTYPE"].ToString();
            v.txtcreatedby = dr["CREATED_BY"].ToString();
            v.txtcreatedate = Convert.ToDateTime(dr["CREATED_DATE"]).ToString("dd/MM/yyyy");
            v.txtupdateby = dr["UPDATED_BY"].ToString();
            v.txtupdatedate = dr["UPDATED_DATE"].ToString() == "" ? "" : Convert.ToDateTime(dr["UPDATED_DATE"]).ToString("dd/MM/yyyy hh:mm tt");

            v.HOSPITALIN = dr["HOSPITAL_IN"].ToString();
            v.ALLERGICMEDICNE = dr["ALLERGIC_MEDICNE"].ToString();
            v.BLOODDISEASE = dr["BLOOD_DISEASE"].ToString();
            v.IS_HEARTDISEASE = dr["IS_HEART_DISEASE"].ToString();
            v.IS_KIDNEYPROBLEM = dr["IS_KIDNEY_PROBLEM"].ToString();
            v.IS_LIVERPROBLEM = dr["IS_LIVER_PROBLEM"].ToString();
            v.IS_LUNGPROBLEMS = dr["IS_LUNG_PROBLEMS"].ToString();
            v.ISASTHAMA = dr["IS_ASTHAMA"].ToString();
            v.ISDIABTIC = dr["IS_DIABTIC"].ToString();
            v.IS_PROLONGEDBLEEDING = dr["IS_PROLONGED_BLEEDING"].ToString();
            v.IS_HIGH_BLOODPRESSURE = dr["IS_HIGH_BLOOD_PRESSURE"].ToString();
            v.IS_HIGH_BLOODPRESSUREMEDCINE = dr["IS_HIGH_BLOOD_PRESSURE_MEDCINE"].ToString();
            v.IS_PREGNANT = dr["IS_PREGNANT"].ToString();
            v.Ortho = dr["PATIENT_EMAIL"].ToString();

            vp.Add(v);


        }

        return vp;
    }


    [WebMethod(true)]
    public static dynamic GetPatientNameByName(string ENname)
    {


        ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
        OracleConnection conn = new OracleConnection();
        conn.ConnectionString = connectionStringSettings.ConnectionString;


        DataSet ds = new DataSet();
        OracleCommand cmd = new OracleCommand();
        OracleDataAdapter adap = new OracleDataAdapter(cmd);
        cmd.Connection = conn; //database connection
        cmd.CommandText = "SP_SearchPatientEnName"; //  Stored procedure name
        cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
        cmd.Parameters.Add("P_enName", OracleDbType.Varchar2).Value = ENname;
        cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
        adap.Fill(ds);

        List<FunPatient> vp = new List<FunPatient>();

        foreach (DataRow dr in ds.Tables[0].Rows)
        {
            FunPatient v = new FunPatient();
            v.ID = dr["PF_SEQ"].ToString();
            v.fileNo = dr["FILE_NO"].ToString();
            v.name_en = dr["NAME"].ToString();
            v.name_ar = dr["NAME_AR"].ToString();
            v.civilid = dr["CIVIL_ID"].ToString();
            v.datemasked = Convert.ToDateTime(dr["BIRTH_DATE"]).ToString("dd/MM/yyyy");
            v.txtmob1 = dr["PATIENT_MOBILE"].ToString();
            v.txtmob2 = dr["PATIENT_MOBILE2"].ToString();
            v.dropnationality = dr["NATIONALITY"].ToString();
            v.dropbranch = dr["BRANCH_NO"].ToString();
            v.dropdoctor = dr["DEF_DOC"].ToString();
            v.dropState = dr["STATE"].ToString();
            v.dropArea = dr["AREA"].ToString();
            v.txtnote = dr["NOTE"].ToString();
            v.txtfilenodate = Convert.ToDateTime(dr["FILE_DATE"]).ToString("dd/MM/yyyy");
            v.dropsource = dr["COURSE"].ToString();
            v.Gender = dr["GENDER"].ToString();
            v.dropmaritalstatus = dr["MARITAL_STATUS"].ToString();
            v.dropempmarket = dr["TEMPNAME"].ToString();
            v.dropempmarketID = dr["TEMP_ID"].ToString();
            v.FreeOP = dr["FREE_OP"].ToString();
            v.OpenFileWay = dr["BY_PHONE"].ToString();
            v.DropBloodType = dr["BLOODTYPE"].ToString();
            v.txtcreatedby = dr["CREATED_BY"].ToString();
            v.txtcreatedate = Convert.ToDateTime(dr["CREATED_DATE"]).ToString("dd/MM/yyyy");
            v.txtupdateby = dr["UPDATED_BY"].ToString();
            v.txtupdatedate = dr["UPDATED_DATE"].ToString() == "" ? "" : Convert.ToDateTime(dr["UPDATED_DATE"]).ToString("dd/MM/yyyy hh:mm tt");

            v.HOSPITALIN = dr["HOSPITAL_IN"].ToString();
            v.ALLERGICMEDICNE = dr["ALLERGIC_MEDICNE"].ToString();
            v.BLOODDISEASE = dr["BLOOD_DISEASE"].ToString();
            v.IS_HEARTDISEASE = dr["IS_HEART_DISEASE"].ToString();
            v.IS_KIDNEYPROBLEM = dr["IS_KIDNEY_PROBLEM"].ToString();
            v.IS_LIVERPROBLEM = dr["IS_LIVER_PROBLEM"].ToString();
            v.IS_LUNGPROBLEMS = dr["IS_LUNG_PROBLEMS"].ToString();
            v.ISASTHAMA = dr["IS_ASTHAMA"].ToString();
            v.ISDIABTIC = dr["IS_DIABTIC"].ToString();
            v.IS_PROLONGEDBLEEDING = dr["IS_PROLONGED_BLEEDING"].ToString();
            v.IS_HIGH_BLOODPRESSURE = dr["IS_HIGH_BLOOD_PRESSURE"].ToString();
            v.IS_HIGH_BLOODPRESSUREMEDCINE = dr["IS_HIGH_BLOOD_PRESSURE_MEDCINE"].ToString();
            v.IS_PREGNANT = dr["IS_PREGNANT"].ToString();
            v.Ortho = dr["PATIENT_EMAIL"].ToString();

            vp.Add(v);


        }

        return vp;
    }




    //protected void BtnNew_Click(object sender, EventArgs e)
    //{

    //    Clear();
    //}



    //private void OnlineInsert() {

    //    MySqlConnection Online_conn = new MySqlConnection();
    //    Online_conn.ConnectionString = Online.ConnectionString;
    //    Online_conn.Open();

    //    var FileNo = Qu.GetMAXPatientFileNo().ToString();
    //    MySqlCommand INSERTVisit = new MySqlCommand("INSERT INTO patient (name,file_no) VALUES ('" + en_name.Text + "','" + FileNo + "' )");

    //    INSERTVisit.Connection = Online_conn;
    //    INSERTVisit.CommandType = CommandType.Text;
    //    INSERTVisit.ExecuteNonQuery();

    //    Online_conn.Close();
    //}

    private void Clear()
    {
        HDDID.Value = "";
        txtfileno.Text = Qu.GetMAXPatientFileNo().ToString();
        OpenFileWay.SelectedValue = "";
        ar_name.Text = "";
        en_name.Text = "";
        txtcivilid.Text = "";
        datemasked.Text = "";
        DropNationality.SelectedValue = "";
        dropgender.SelectedValue = "M";
        txtmob1.Text = "";
        txtmob2.Text = "";
        dropmaritalstatus.SelectedValue = "S";
        dropbranch.SelectedValue = HttpContext.Current.Session["UserBranch"].ToString();
        dropsource.SelectedValue = "";
        dropempmarket.SelectedValue = "";
        DropBloodType.SelectedValue = "";
        txtfilenodate.Text = DateTime.Now.ToString("dd/MM/yyyy");
        dropdoctor.SelectedValue = "";
        dropState.SelectedValue = "";
        dropArea.SelectedValue = "";
        txtnote.Text = "";

    }

    protected void SaveUploads_Click(object sender, EventArgs e)
    {

        //OracleConnection conn = new OracleConnection();
        //conn.ConnectionString = connectionStringSettings.ConnectionString;
        //try
        //{

        //    conn.Open();

        //    string UploadCivil_strname = Path.GetFileName(Guid.NewGuid() + "_" + UploadCivil_img.FileName.ToString());
        //    string fileExtension1 = Path.GetExtension(UploadCivil_strname);
        //    if (UploadCivil_strname != string.Empty)
        //        UploadCivil_img.PostedFile.SaveAs(Server.MapPath("../DOCUMENTS/") + UploadCivil_strname);


        //    string UploadInsurande_strname = Path.GetFileName(Guid.NewGuid() + "_" + UploadInsurande_img.FileName.ToString()); 
        //    string fileExtension2 = Path.GetExtension(UploadInsurande_strname);
        //    if (UploadInsurande_strname != string.Empty)
        //        UploadInsurande_img.PostedFile.SaveAs(Server.MapPath("../DOCUMENTS/") + UploadInsurande_strname);

        //    string Uploadsurgery_strname = Path.GetFileName(Guid.NewGuid() + "_" + Uploadsurgery_img.FileName.ToString());
        //    string fileExtension3 = Path.GetExtension(Uploadsurgery_strname);
        //    if (Uploadsurgery_strname != string.Empty)
        //        Uploadsurgery_img.PostedFile.SaveAs(Server.MapPath("../DOCUMENTS/") + Uploadsurgery_strname);

        //    string FileUpload1_strname = Path.GetFileName(Guid.NewGuid() + "_" + FileUpload1.FileName.ToString());
        //    string fileExtension4 = Path.GetExtension(FileUpload1_strname);
        //    if (FileUpload1_strname != string.Empty)
        //        FileUpload1.PostedFile.SaveAs(Server.MapPath("../DOCUMENTS/") + FileUpload1_strname);

        //    string FileUpload2_strname = Path.GetFileName(Guid.NewGuid() + "_" + FileUpload2.FileName.ToString());
        //    string fileExtension5 = Path.GetExtension(FileUpload2_strname);
        //    if (FileUpload2_strname != string.Empty)
        //        FileUpload2.PostedFile.SaveAs(Server.MapPath("../DOCUMENTS/") + FileUpload2_strname);

        //    string FileUpload3_strname = Path.GetFileName(Guid.NewGuid() + "_" + FileUpload3.FileName.ToString());
        //    string fileExtension6 = Path.GetExtension(FileUpload3_strname);
        //    if (FileUpload3_strname != string.Empty)
        //        FileUpload3.PostedFile.SaveAs(Server.MapPath("../DOCUMENTS/") + FileUpload3_strname);

        //    string FileUpload4_strname = Path.GetFileName(Guid.NewGuid() + "_" + FileUpload4.FileName.ToString());
        //    string fileExtension7 = Path.GetExtension(FileUpload4_strname);
        //    if (FileUpload4_strname != string.Empty)
        //        FileUpload4.PostedFile.SaveAs(Server.MapPath("../DOCUMENTS/") + FileUpload4_strname);

        //    string FileUpload5_strname = Path.GetFileName(Guid.NewGuid() + "_" + FileUpload5.FileName.ToString());
        //    string fileExtension8 = Path.GetExtension(FileUpload5_strname);
        //    if (FileUpload5_strname != string.Empty)
        //        FileUpload5.PostedFile.SaveAs(Server.MapPath("../DOCUMENTS/") + FileUpload5_strname);


        //    OracleCommand INSERTVisit = new OracleCommand("INSERT INTO PATIENT_FILE_DOCUMENTS (PATIENT_FILENO,P_CIVIL_ID,P_INS_CARD,P_UPLOAD_SURGERY,FILEUPLOAD1,FILEUPLOAD2,FILEUPLOAD3,FILEUPLOAD4,FILEUPLOAD5) VALUES ('"
        //        + HDDID.Value + "' , '" 
        //        + UploadCivil_strname + "','"
        //        + UploadInsurande_strname + "','"
        //        + Uploadsurgery_strname + "','"
        //        + FileUpload1_strname + "','"
        //        + FileUpload2_strname + "','"
        //        + FileUpload3_strname + "','"
        //        + FileUpload4_strname + "','"
        //        + FileUpload5_strname + "' )");

        //    INSERTVisit.Connection = conn;
        //    INSERTVisit.CommandType = CommandType.Text;
        //    INSERTVisit.ExecuteNonQuery();

        //    WebHelper.ShowMSG(this, "تم الحفظ بنجاح", "Data Saved Successfully", 1);





        //   // Clear();
        //}
        //catch (System.Data.ConstraintException ex)
        //{
        //    Console.WriteLine("Exception of type {0} occurred.", ex.GetType());
        //}
        //finally
        //{
        //    conn.Close();
        //}

    }



}
}