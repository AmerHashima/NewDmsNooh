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
    public partial class NewPrintPatientFile : System.Web.UI.Page
    {

        public class GetPrintPatientFile
        {
            public string PF_SEQ { get; set; }
            public string BRANCH_NAME { get; set; }
            public string FILE_NO { get; set; }
            public string NAME { get; set; }
            public string NAME_AR { get; set; }
            public string FILE_DATE { get; set; }
            public string CIVIL_ID { get; set; }
            public string PATIENT_MOBILE { get; set; }
            public string GENDER { get; set; }
            public string NATIONALITY { get; set; }
            public string BIRTH_DATE { get; set; }
            public string MARITAL { get; set; }
            public string PSOURCE { get; set; }
            public string STATE_NAME { get; set; }
            public string AREA_NAME { get; set; }
            public string SIGNATUREPHOTO { get; set; }
            public string HOSPITAL_IN { get; set; }
            public string ALLERGIC_MEDICNE { get; set; }
            public string BLOOD_DISEASE { get; set; }
            public string IS_HEART_DISEASE { get; set; }
            public string IS_KIDNEY_PROBLEM { get; set; }
            public string IS_LIVER_PROBLEM { get; set; }
            public string IS_LUNG_PROBLEMS { get; set; }
            public string IS_ASTHAMA { get; set; }
            public string IS_DIABTIC { get; set; }
            public string IS_PROLONGED_BLEEDING { get; set; }
            public string IS_HIGH_BLOOD_PRESSURE { get; set; }
            public string IS_HIGH_BLOOD_PRESSURE_MEDCINE { get; set; }
            public string IS_PREGNANT { get; set; }
            public string otherProb { get; set; }
            public string P_CIVIL_ID { get; set; }
            public string P_INS_CARD { get; set; }
            public string P_UPLOAD_SURGERY { get; set; }
            public string FILEUPLOAD1 { get; set; }
            public string FILEUPLOAD2 { get; set; }
            public string FILEUPLOAD3 { get; set; }
            public string FILEUPLOAD4 { get; set; }
            public string FILEUPLOAD5 { get; set; }
        }


        public class FunPPOINTMENT_TREAT
        {
            public string Treat_No { get; set; }
            public string Treat_Code { get; set; }
            public string TREATMENT_AMOUNT { get; set; }
            public string Treat_Name { get; set; }
            public string PRICE { get; set; }
            public string CASHIERNOTE { get; set; }
            public string PAYDATE { get; set; }
            public string PAIDDONE { get; set; }
            public string LAB_REQUESTNO { get; set; }
            public string ToothNO { get; set; }
            public string datePlan { get; set; }
            public string EMP_NAME { get; set; }
            public string NOTE { get; set; }
            public string CREATED_DATE { get; set; }
            public string SIGNATUREPHOTO { get; set; }
            public string StatusT { get; set; }
            public string LabID { get; set; }
            public string Doc_NAME { get; set; }
            public string Lab_Name { get; set; }
            public string ID { get; set; }
            public string DocPrice { get; set; }
            public string value1 { get; set; }
            public string value2 { get; set; }
            public string value3 { get; set; }
            public string value4 { get; set; }
            public string value5 { get; set; }
            public string value6 { get; set; }
            public string value7 { get; set; }
            public string value8 { get; set; }

            public string value9 { get; set; }
            public string value10 { get; set; }
            public string value11 { get; set; }
            public string value12 { get; set; }
            public string value13 { get; set; }
            public string value14 { get; set; }
            public string value15 { get; set; }
            public string value16 { get; set; }
            public string value17 { get; set; }
            public string value18 { get; set; }
            public string value19 { get; set; }
            public string value20 { get; set; }
            public string value21 { get; set; }
            public string value22 { get; set; }
            public string value23 { get; set; }
            public string value24 { get; set; }
            public string value25 { get; set; }
            public string value26 { get; set; }
            public string value27 { get; set; }
            public string value28 { get; set; }
            public string value29 { get; set; }
            public string value30 { get; set; }
            public string value31 { get; set; }
            public string value32 { get; set; }
            public string value33 { get; set; }
            public string value34 { get; set; }
            public string value35 { get; set; }
            public string value36 { get; set; }
            public string value37 { get; set; }
            public string value38 { get; set; }
            public string value39 { get; set; }
            public string value40 { get; set; }
            public string value41 { get; set; }
            public string value42 { get; set; }
            public string value43 { get; set; }
            public string value44 { get; set; }
            public string value45 { get; set; }
            public string value46 { get; set; }
            public string value47 { get; set; }
            public string value48 { get; set; }
            public string value49 { get; set; }
            public string value50 { get; set; }
            public string value51 { get; set; }
            public string value52 { get; set; }

        }


        public class TSFunPPOINTMENT_TREAT
        {
            public string ID { get; set; }
            public string APPT { get; set; }
            public string DATE_SR { get; set; }
            public string S_RENDERED { get; set; }
            public string CODE_NO { get; set; }
            public string DOCTORS { get; set; }
            public string CASHIER { get; set; }
            public string INVOICE_NO { get; set; }
            public string PAID { get; set; }
            public string BALANCE { get; set; }
            public string DIAGNOSIS { get; set; }
            public string IMPLANT { get; set; }



        }
        protected void Page_Load(object sender, EventArgs e)
        {

        }




        [WebMethod(true)]
        public static dynamic FunPrintPatientFile(int fno)
        {
            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;


            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_GETPATIENTPRINTFILE"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("P_fileNo", OracleDbType.Int32).Value = fno;
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);


            List<GetPrintPatientFile> vp = new List<GetPrintPatientFile>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                GetPrintPatientFile v = new GetPrintPatientFile();
                v.PF_SEQ = dr["PF_SEQ"].ToString();
                v.BRANCH_NAME = dr["BRANCH_NAME"].ToString();
                v.FILE_NO = dr["FILE_NO"].ToString();
                v.NAME = dr["NAME"].ToString();
                v.NAME_AR = dr["NAME_AR"].ToString();
                v.FILE_DATE = Convert.ToDateTime(dr["FILE_DATE"]).ToString("dd/MM/yyyy");
                v.CIVIL_ID = dr["CIVIL_ID"].ToString();
                v.BIRTH_DATE = Convert.ToDateTime(dr["BIRTH_DATE"]).ToString("dd/MM/yyyy");
                v.PATIENT_MOBILE = dr["PATIENT_MOBILE"].ToString();
                v.PSOURCE = dr["PSOURCE"].ToString();
                v.GENDER = dr["GENDER"].ToString();
                v.NATIONALITY = dr["NATIONALITY"].ToString();
                v.MARITAL = dr["MARITAL"].ToString();
                v.STATE_NAME = dr["STATE_NAME"].ToString();
                v.AREA_NAME = dr["AREA_NAME"].ToString();
                v.SIGNATUREPHOTO = dr["SIGNATUREPHOTO"].ToString();
                v.HOSPITAL_IN = dr["HOSPITAL_IN"].ToString();
                v.ALLERGIC_MEDICNE = dr["ALLERGIC_MEDICNE"].ToString();
                v.BLOOD_DISEASE = dr["BLOOD_DISEASE"].ToString();
                v.IS_HEART_DISEASE = dr["IS_HEART_DISEASE"].ToString();
                v.IS_KIDNEY_PROBLEM = dr["IS_KIDNEY_PROBLEM"].ToString();
                v.IS_LIVER_PROBLEM = dr["IS_LIVER_PROBLEM"].ToString();
                v.IS_LUNG_PROBLEMS = dr["IS_LUNG_PROBLEMS"].ToString();
                v.IS_ASTHAMA = dr["IS_ASTHAMA"].ToString();
                v.IS_DIABTIC = dr["IS_DIABTIC"].ToString();
                v.IS_PROLONGED_BLEEDING = dr["IS_PROLONGED_BLEEDING"].ToString();
                v.IS_HIGH_BLOOD_PRESSURE = dr["IS_HIGH_BLOOD_PRESSURE"].ToString();
                v.IS_HIGH_BLOOD_PRESSURE_MEDCINE = dr["IS_HIGH_BLOOD_PRESSURE_MEDCINE"].ToString();
                v.IS_PREGNANT = dr["IS_PREGNANT"].ToString();
                v.otherProb = dr["otherProb"].ToString();
                vp.Add(v);


            }
            return vp;
        }


        [WebMethod(true)]
        public static dynamic PATIENT_FILE_DOCUMENTS(int fno)
        {
            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;


            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_PATIENT_FILE_DOCUMENTS"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("P_Patient", OracleDbType.Int32).Value = fno;
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);


            List<GetPrintPatientFile> vp = new List<GetPrintPatientFile>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                GetPrintPatientFile v = new GetPrintPatientFile();
                v.P_CIVIL_ID = dr["P_CIVIL_ID"].ToString();
                v.P_INS_CARD = dr["P_INS_CARD"].ToString();
                v.P_UPLOAD_SURGERY = dr["P_UPLOAD_SURGERY"].ToString();
                v.FILEUPLOAD1 = dr["FILEUPLOAD1"].ToString();
                v.FILEUPLOAD2 = dr["FILEUPLOAD2"].ToString();
                v.FILEUPLOAD3 = dr["FILEUPLOAD3"].ToString();
                v.FILEUPLOAD4 = dr["FILEUPLOAD4"].ToString();
                v.FILEUPLOAD5 = dr["FILEUPLOAD5"].ToString();

                vp.Add(v);


            }
            return vp;
        }




        [WebMethod(true)]
        public static dynamic LoadTreatments(int appID, int PatientID)
        {
            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;


            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_TREATMENTPLAN"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("P_appID", OracleDbType.Int32).Value = appID;
            cmd.Parameters.Add("P_Patient", OracleDbType.Int32).Value = PatientID;
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);

            List<FunPPOINTMENT_TREAT> vp = new List<FunPPOINTMENT_TREAT>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                FunPPOINTMENT_TREAT v = new FunPPOINTMENT_TREAT();
                v.Treat_No = dr["Treat_No"].ToString();
                v.Treat_Code = dr["Treat_Code"].ToString();
                v.TREATMENT_AMOUNT = dr["QTY"].ToString();
                v.Treat_Name = dr["Treat_Name"].ToString();
                v.Lab_Name = dr["Lab_Name"].ToString();
                v.Doc_NAME = dr["EMP_NAME"].ToString();
                v.PRICE = dr["PRICE"].ToString();
                // v.ToothNO = dr["ToothNO"].ToString();
                v.value1 = dr["value1"].ToString() != "" ? '(' + dr["value1"].ToString() + ')' : "";
                v.value2 = dr["value2"].ToString() != "" ? '(' + dr["value2"].ToString() + ')' : "";
                v.value3 = dr["value3"].ToString() != "" ? '(' + dr["value3"].ToString() + ')' : "";
                v.value4 = dr["value4"].ToString() != "" ? '(' + dr["value4"].ToString() + ')' : "";
                v.value5 = dr["value5"].ToString() != "" ? '(' + dr["value5"].ToString() + ')' : "";
                v.value6 = dr["value6"].ToString() != "" ? '(' + dr["value6"].ToString() + ')' : "";
                v.value7 = dr["value7"].ToString() != "" ? '(' + dr["value7"].ToString() + ')' : "";
                v.value8 = dr["value8"].ToString() != "" ? '(' + dr["value8"].ToString() + ')' : "";
                v.value9 = dr["value9"].ToString() != "" ? '(' + dr["value9"].ToString() + ')' : "";
                v.value10 = dr["value10"].ToString() != "" ? '(' + dr["value10"].ToString() + ')' : "";
                v.value11 = dr["value11"].ToString() != "" ? '(' + dr["value11"].ToString() + ')' : "";
                v.value12 = dr["value12"].ToString() != "" ? '(' + dr["value12"].ToString() + ')' : "";
                v.value13 = dr["value13"].ToString() != "" ? '(' + dr["value13"].ToString() + ')' : "";
                v.value14 = dr["value14"].ToString() != "" ? '(' + dr["value14"].ToString() + ')' : "";
                v.value15 = dr["value15"].ToString() != "" ? '(' + dr["value15"].ToString() + ')' : "";
                v.value16 = dr["value16"].ToString() != "" ? '(' + dr["value16"].ToString() + ')' : "";
                v.value17 = dr["value17"].ToString() != "" ? '(' + dr["value17"].ToString() + ')' : "";
                v.value18 = dr["value18"].ToString() != "" ? '(' + dr["value18"].ToString() + ')' : "";
                v.value19 = dr["value19"].ToString() != "" ? '(' + dr["value19"].ToString() + ')' : "";
                v.value20 = dr["value20"].ToString() != "" ? '(' + dr["value20"].ToString() + ')' : "";
                v.value21 = dr["value21"].ToString() != "" ? '(' + dr["value21"].ToString() + ')' : "";
                v.value22 = dr["value22"].ToString() != "" ? '(' + dr["value22"].ToString() + ')' : "";
                v.value23 = dr["value23"].ToString() != "" ? '(' + dr["value23"].ToString() + ')' : "";
                v.value24 = dr["value24"].ToString() != "" ? '(' + dr["value24"].ToString() + ')' : "";
                v.value25 = dr["value25"].ToString() != "" ? '(' + dr["value25"].ToString() + ')' : "";
                v.value26 = dr["value26"].ToString() != "" ? '(' + dr["value26"].ToString() + ')' : "";
                v.value27 = dr["value27"].ToString() != "" ? '(' + dr["value27"].ToString() + ')' : "";
                v.value28 = dr["value28"].ToString() != "" ? '(' + dr["value28"].ToString() + ')' : "";
                v.value29 = dr["value29"].ToString() != "" ? '(' + dr["value29"].ToString() + ')' : "";
                v.value30 = dr["value30"].ToString() != "" ? '(' + dr["value30"].ToString() + ')' : "";
                v.value31 = dr["value31"].ToString() != "" ? '(' + dr["value31"].ToString() + ')' : "";
                v.value32 = dr["value32"].ToString() != "" ? '(' + dr["value32"].ToString() + ')' : "";
                v.value33 = dr["value33"].ToString() != "" ? '(' + dr["value33"].ToString() + ')' : "";
                v.value34 = dr["value34"].ToString() != "" ? '(' + dr["value34"].ToString() + ')' : "";
                v.value35 = dr["value35"].ToString() != "" ? '(' + dr["value35"].ToString() + ')' : "";
                v.value36 = dr["value36"].ToString() != "" ? '(' + dr["value36"].ToString() + ')' : "";
                v.value37 = dr["value37"].ToString() != "" ? '(' + dr["value37"].ToString() + ')' : "";
                v.value38 = dr["value38"].ToString() != "" ? '(' + dr["value38"].ToString() + ')' : "";
                v.value39 = dr["value39"].ToString() != "" ? '(' + dr["value39"].ToString() + ')' : "";
                v.value40 = dr["value40"].ToString() != "" ? '(' + dr["value40"].ToString() + ')' : "";
                v.value41 = dr["value41"].ToString() != "" ? '(' + dr["value41"].ToString() + ')' : "";
                v.value42 = dr["value42"].ToString() != "" ? '(' + dr["value42"].ToString() + ')' : "";
                v.value43 = dr["value43"].ToString() != "" ? '(' + dr["value43"].ToString() + ')' : "";
                v.value44 = dr["value44"].ToString() != "" ? '(' + dr["value44"].ToString() + ')' : "";
                v.value45 = dr["value45"].ToString() != "" ? '(' + dr["value45"].ToString() + ')' : "";
                v.value46 = dr["value46"].ToString() != "" ? '(' + dr["value46"].ToString() + ')' : "";
                v.value47 = dr["value47"].ToString() != "" ? '(' + dr["value47"].ToString() + ')' : "";
                v.value48 = dr["value48"].ToString() != "" ? '(' + dr["value48"].ToString() + ')' : "";
                v.value49 = dr["value49"].ToString() != "" ? '(' + dr["value49"].ToString() + ')' : "";
                v.value50 = dr["value50"].ToString() != "" ? '(' + dr["value50"].ToString() + ')' : "";
                v.value51 = dr["value51"].ToString() != "" ? '(' + dr["value51"].ToString() + ')' : "";
                v.value52 = dr["value52"].ToString() != "" ? '(' + dr["value52"].ToString() + ')' : "";

                v.datePlan = Convert.ToDateTime(dr["datePlan"]).ToString("dd/MM/yyyy");
                v.StatusT = dr["StatusT"].ToString();
                v.LabID = dr["LabID"].ToString();
                v.DocPrice = dr["DocPrice"].ToString();
                vp.Add(v);
            }



            return vp;


        }



        [WebMethod(true)]
        public static dynamic LoadTreatmentsU(int PatientID)
        {
            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;


            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_TREATMENTPLAN_Note"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("P_Patient", OracleDbType.Int32).Value = PatientID;
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);

            List<FunPPOINTMENT_TREAT> vp = new List<FunPPOINTMENT_TREAT>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                FunPPOINTMENT_TREAT v = new FunPPOINTMENT_TREAT();
                v.EMP_NAME = dr["EMP_NAME"].ToString();
                v.NOTE = dr["NOTE"].ToString();
                v.CREATED_DATE = Convert.ToDateTime(dr["CREATED_DATE"]).ToString("dd/MM/yyyy");
                v.SIGNATUREPHOTO = dr["SIGNATUREPHOTO"].ToString();
                vp.Add(v);
            }



            return vp;


        }



        [WebMethod(true)]
        public static dynamic TSLoadTreatments(int PatientID)
        {
            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;


            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_SERVICE_RENDERD"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("P_PATIENT_ID", OracleDbType.Int32).Value = PatientID;
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);

            List<TSFunPPOINTMENT_TREAT> vp = new List<TSFunPPOINTMENT_TREAT>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                TSFunPPOINTMENT_TREAT v = new TSFunPPOINTMENT_TREAT();
                v.ID = dr["ID"].ToString();
                v.APPT = dr["APPT"].ToString();
                v.DATE_SR = Convert.ToDateTime(dr["DATE_SR"]).ToString("dd/MM/yyyy");
                v.S_RENDERED = dr["S_RENDERED"].ToString();
                v.CODE_NO = dr["CODE_NO"].ToString();
                v.DOCTORS = dr["DOCTORS"].ToString();
                v.CASHIER = dr["CASHIER"].ToString();
                v.INVOICE_NO = dr["INVOICE_NO"].ToString();
                v.PAID = dr["PAID"].ToString();
                v.BALANCE = dr["BALANCE"].ToString();
                v.DIAGNOSIS = dr["DIAGNOSIS"].ToString();
                v.IMPLANT = dr["IMPLANT_TYPE"].ToString();
                vp.Add(v);
            }



            return vp;


        }

    }
}