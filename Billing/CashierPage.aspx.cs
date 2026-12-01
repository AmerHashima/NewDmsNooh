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

namespace NEWDMS.Billing
{
    public class FunPatientAdvance
    {
        public string ACCBALANCE { get; set; }
        public string PAID_DONE { get; set; }
        public string TOTAL_PRICE { get; set; }
        public string PAA_SEQ { get; set; }
    }

    public class FunCollectedNot
    {
        public string Totalpaidmoney { get; set; }
        public string paidmoneyTODAY { get; set; }
        public string UNPAID { get; set; }
        public string futuretcost { get; set; }
    }


    public class Funsearchtxts
    {
        public string id { get; set; }
        public string fileNo { get; set; }
        public string name_en { get; set; }
        public string name_ar { get; set; }
        public string mobile { get; set; }
        public string civil { get; set; }


    }

    public class FunAllBillPatientFile
    {
        public string BILL_NO { get; set; }
        public string PF_SEQ { get; set; }
        public string BILL_DATE { get; set; }
        public string PAY_DATE { get; set; }
        public string BILL_TYPE { get; set; }
        public string EMP_NAME { get; set; }
        public string C_NOTE { get; set; }
        public string NOTE_TO_CASHIER { get; set; }
        public string APPT_SEQ { get; set; }
        public string TOTALPRICE { get; set; }
        public string TP_SEQ { get; set; }
        public string tot { get; set; }
        public string PAID_DONE { get; set; }
        public string PARTIALPAY { get; set; }
    }

    public class FunAllDataBill
    {
        public string RequestNo { get; set; }
        public string LabCode { get; set; }
        public string labName_en { get; set; }
        public string labName_ar { get; set; }
        public string price { get; set; }
        public string ammount { get; set; }
        public string TREATMEANTID { get; set; }
        public string TREATMENTCODE { get; set; }
        public string TREATMENT_DESCENG { get; set; }
        public string TREATMENTPRICE { get; set; }
        public string TREATMENTAMOUNT { get; set; }
        public string ISINSURANCE { get; set; }
        public string DISCOUNTBILL { get; set; }
        public string REAL_DISCOUNT { get; set; }
        public string companyName { get; set; }
        public string TOTALPRICE { get; set; }
        public string PAYMODE { get; set; }
        public string OPEN_FILE_FEES { get; set; }
        public string BillTOTALPRICE { get; set; }
        public string sumPriceTrest { get; set; }
        public string AdvanceNo { get; set; }
        public string ACCOUNTCREATIONDATE { get; set; }
        public string ACCOUNTBASE { get; set; }
        public string last_balance { get; set; }
        public string rechargevalue { get; set; }
        public string TransFrom { get; set; }
        public string Transto { get; set; }
        public string totalCost { get; set; }

    }


    public class Fungamayabypatient
    {
        public string CardBALANCE { get; set; }
        public string CARD_NUMBER { get; set; }
        public string CREATE_DATE { get; set; }
        public string CARD_VALUE { get; set; }

    }


    public partial class CashierPage : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {


            this.Title = "Cashier Page";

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


        //public class BranchNamess
        //{
        //    public string BranchNameTop;
        //    public string IDs;
        //}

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

            //var CivilIDEx = ds.Tables[0].Rows[0]["BRANCH_NO"].ToString();

            //BranchNamess objEmployee = new BranchNamess();
            //objEmployee.BranchNameTop = ds.Tables[0].Rows[0]["BrancName"].ToString();
            //objEmployee.IDs = "1";

            //if (CivilIDEx != Branch)
            //{
            //    return objEmployee;
            //}
            //else
            //{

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
            //}

        }



        [WebMethod(true)]
        public static dynamic GetPatientAdvance(int fileNo)
        {

            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;


            //  DateTime date = WebHelper.DateFormat(dt);

            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_GetPatientAdvance"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("P_fileNo", OracleDbType.Int32).Value = fileNo;
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);

            List<FunPatientAdvance> vp = new List<FunPatientAdvance>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                FunPatientAdvance v = new FunPatientAdvance();
                v.ACCBALANCE = dr["ACCOUNT_BALANCE"].ToString();
                v.PAID_DONE = dr["PAID_DONE"].ToString();

                vp.Add(v);

            }

            return vp;


        }



        [WebMethod(true)]
        public static dynamic TOTALPAIDMONEYNOTE(int fileNo)
        {

            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_TOTALPAIDMONEYNOTE"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("P_fileNo", OracleDbType.Int32).Value = fileNo;
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);

            List<FunCollectedNot> vp = new List<FunCollectedNot>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                FunCollectedNot v = new FunCollectedNot();
                v.Totalpaidmoney = dr["paid_money"].ToString();

                vp.Add(v);

            }

            return vp;


        }


        [WebMethod(true)]
        public static dynamic TODAYPAIDMONEYNOTE(int fileNo)
        {

            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_TODAYPAIDMONEYNOTE"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("P_fileNo", OracleDbType.Int32).Value = fileNo;
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);

            List<FunCollectedNot> vp = new List<FunCollectedNot>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                FunCollectedNot v = new FunCollectedNot();
                v.paidmoneyTODAY = dr["paid_money_TODAY"].ToString();

                vp.Add(v);

            }

            return vp;


        }




        [WebMethod(true)]
        public static dynamic UNPAIDMONEYNOTE(int fileNo)
        {

            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_UNPAIDMONEYNOTE"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("P_fileNo", OracleDbType.Int32).Value = fileNo;
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);

            List<FunCollectedNot> vp = new List<FunCollectedNot>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                FunCollectedNot v = new FunCollectedNot();
                v.UNPAID = dr["UNPAID"].ToString();

                vp.Add(v);

            }

            return vp;


        }


        [WebMethod(true)]
        public static dynamic FUTURE_BILLNOTE(int fileNo)
        {

            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_FUTURE_BILLNOTE"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("P_fileNo", OracleDbType.Int32).Value = fileNo;
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);

            List<FunCollectedNot> vp = new List<FunCollectedNot>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                FunCollectedNot v = new FunCollectedNot();
                v.futuretcost = dr["future_t_cost"].ToString();

                vp.Add(v);

            }

            return vp;


        }




        [WebMethod(true)]
        public static dynamic GetAllBillPatientFile(int fileNo, int Branch, string Type)
        {

            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_AllBILLPATIENTFILE"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("A_Patient", OracleDbType.Int32).Value = fileNo;
            cmd.Parameters.Add("A_Branch", OracleDbType.Int32).Value = Branch;
            cmd.Parameters.Add("A_Type", OracleDbType.Varchar2).Value = Type;
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);

            List<FunAllBillPatientFile> vp = new List<FunAllBillPatientFile>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                FunAllBillPatientFile v = new FunAllBillPatientFile();
                v.BILL_NO = dr["BILL_NO"].ToString();
                v.PF_SEQ = dr["PF_SEQ"].ToString();
                v.BILL_DATE = Convert.ToDateTime(dr["BILL_DATE"]).ToString("dd/MM/yyyy hh:mm tt", CultureInfo.InvariantCulture);
                v.PAY_DATE = dr["PAY_DATE"].ToString() == "" ? "" : Convert.ToDateTime(dr["PAY_DATE"]).ToString("dd/MM/yyyy hh:mm tt", CultureInfo.InvariantCulture);
                v.BILL_TYPE = dr["BILL_TYPE"].ToString();
                v.EMP_NAME = dr["EMP_NAME"].ToString();
                v.C_NOTE = dr["C_NOTE"].ToString();
                v.NOTE_TO_CASHIER = dr["NOTE_TO_CASHIER"].ToString();
                v.APPT_SEQ = dr["APPT_SEQ"].ToString() == "" ? "null" : dr["APPT_SEQ"].ToString();
                v.TP_SEQ = dr["TP_SEQ"].ToString() == "" ? "null" : dr["TP_SEQ"].ToString();
                v.TOTALPRICE = dr["TOTAL_PRICE"].ToString();
                v.tot = dr["tot"].ToString();
                v.PAID_DONE = dr["PAID_DONE"].ToString();
                v.PARTIALPAY = dr["PARTIAL_PAY"].ToString();
                vp.Add(v);

            }
            return vp;

        }


        [WebMethod(true)]
        public static dynamic AllBILLPatientFileByDatePaid(int fileNo, int Branch, string Type, string Date)
        {

            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            // DateTime date = WebHelper.DateFormat(Date);

            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_AllBILLPatientFileByDateP"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("A_Patient", OracleDbType.Int32).Value = fileNo;
            cmd.Parameters.Add("A_Branch", OracleDbType.Int32).Value = Branch;
            cmd.Parameters.Add("A_Type", OracleDbType.Varchar2).Value = Type;
            cmd.Parameters.Add("A_date", OracleDbType.Varchar2).Value = Date;

            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);

            List<FunAllBillPatientFile> vp = new List<FunAllBillPatientFile>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                FunAllBillPatientFile v = new FunAllBillPatientFile();
                v.BILL_NO = dr["BILL_NO"].ToString();
                v.PF_SEQ = dr["PF_SEQ"].ToString();
                v.BILL_DATE = Convert.ToDateTime(dr["BILL_DATE"]).ToString("dd/MM/yyyy hh:mm tt", CultureInfo.InvariantCulture);
                v.PAY_DATE = dr["PAY_DATE"].ToString() == "" ? "" : Convert.ToDateTime(dr["PAY_DATE"]).ToString("dd/MM/yyyy hh:mm tt", CultureInfo.InvariantCulture);
                v.BILL_TYPE = dr["BILL_TYPE"].ToString();
                v.EMP_NAME = dr["EMP_NAME"].ToString();
                v.C_NOTE = dr["C_NOTE"].ToString();
                v.NOTE_TO_CASHIER = dr["NOTE_TO_CASHIER"].ToString();
                v.APPT_SEQ = dr["APPT_SEQ"].ToString() == "" ? "null" : dr["APPT_SEQ"].ToString();
                v.TP_SEQ = dr["TP_SEQ"].ToString() == "" ? "null" : dr["TP_SEQ"].ToString();
                v.TOTALPRICE = dr["TOTAL_PRICE"].ToString();
                v.tot = dr["tot"].ToString();
                v.PAID_DONE = dr["PAID_DONE"].ToString();
                v.PARTIALPAY = dr["PARTIAL_PAY"].ToString();
                vp.Add(v);

            }

            return vp;


        }

        [WebMethod(true)]
        public static dynamic AllBILLPatientFileByDate(int fileNo, int Branch, string Type, string Date)
        {

            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            // DateTime date = WebHelper.DateFormat(Date);

            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_AllBILLPatientFileByDate"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("A_Patient", OracleDbType.Int32).Value = fileNo;
            cmd.Parameters.Add("A_Branch", OracleDbType.Int32).Value = Branch;
            cmd.Parameters.Add("A_Type", OracleDbType.Varchar2).Value = Type;
            cmd.Parameters.Add("A_date", OracleDbType.Varchar2).Value = Date;

            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);

            List<FunAllBillPatientFile> vp = new List<FunAllBillPatientFile>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                FunAllBillPatientFile v = new FunAllBillPatientFile();
                v.BILL_NO = dr["BILL_NO"].ToString();
                v.PF_SEQ = dr["PF_SEQ"].ToString();
                v.BILL_DATE = Convert.ToDateTime(dr["BILL_DATE"]).ToString("dd/MM/yyyy hh:mm tt", CultureInfo.InvariantCulture);
                v.PAY_DATE = dr["PAY_DATE"].ToString() == "" ? "" : Convert.ToDateTime(dr["PAY_DATE"]).ToString("dd/MM/yyyy hh:mm tt", CultureInfo.InvariantCulture);
                v.BILL_TYPE = dr["BILL_TYPE"].ToString();
                v.EMP_NAME = dr["EMP_NAME"].ToString();
                v.C_NOTE = dr["C_NOTE"].ToString();
                v.NOTE_TO_CASHIER = dr["NOTE_TO_CASHIER"].ToString();
                v.APPT_SEQ = dr["APPT_SEQ"].ToString() == "" ? "null" : dr["APPT_SEQ"].ToString();
                v.TP_SEQ = dr["TP_SEQ"].ToString() == "" ? "null" : dr["TP_SEQ"].ToString();
                v.TOTALPRICE = dr["TOTAL_PRICE"].ToString();
                v.tot = dr["tot"].ToString();
                v.PAID_DONE = dr["PAID_DONE"].ToString();
                v.PARTIALPAY = dr["PARTIAL_PAY"].ToString();
                vp.Add(v);

            }

            return vp;


        }


        [WebMethod(true)]
        public static dynamic GetlabBillById(int BILLNO)
        {

            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_All_DATA_BILLS"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("A_BILLNO", OracleDbType.Int32).Value = BILLNO;
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);

            List<FunAllDataBill> vp = new List<FunAllDataBill>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                FunAllDataBill v = new FunAllDataBill();
                v.RequestNo = dr["LAB_REQUEST_NO"].ToString();
                v.LabCode = dr["LAB_OPERATION_ID"].ToString();
                v.labName_en = dr["LAP_OPERATION_DESC_EN"].ToString();
                v.labName_ar = dr["LAP_OPERATION_DESC_AR"].ToString();
                v.price = dr["LAP_OPERATION_FEES"].ToString();
                v.ammount = dr["QTY"].ToString();
                v.PAYMODE = dr["PAY_MODE"].ToString();
                v.BillTOTALPRICE = dr["TOTAL_PRICE"].ToString();
                vp.Add(v);

            }

            return vp;


        }


        [WebMethod(true)]
        public static dynamic GetTreatmentBillById(int BILLNO)
        {

            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_All_DATA_BILLS"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("A_BILLNO", OracleDbType.Int32).Value = BILLNO;
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);

            List<FunAllDataBill> vp = new List<FunAllDataBill>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                FunAllDataBill v = new FunAllDataBill();
                v.TREATMEANTID = dr["TREATMEANT_ID"].ToString();
                v.TREATMENTCODE = dr["TREATMENT_CODE"].ToString();
                v.TREATMENT_DESCENG = dr["TREATMENT_DESC_ENG"].ToString();
                v.TREATMENTPRICE = dr["PRICE"].ToString();
                v.TREATMENTAMOUNT = dr["TREATMENT_AMOUNT"].ToString();
                v.ISINSURANCE = dr["IS_INSURANCE"].ToString() == "" ? "N" : dr["IS_INSURANCE"].ToString();
                v.DISCOUNTBILL = dr["DISCOUNT_BILL"].ToString() == "" ? "0" : dr["DISCOUNT_BILL"].ToString();
                v.REAL_DISCOUNT = dr["IP_REAL_DISCOUNT"].ToString();
                v.companyName = dr["companyName"].ToString();
                v.PAYMODE = dr["PAY_MODE"].ToString();
                v.BillTOTALPRICE = dr["TOTAL_PRICE"].ToString();
                v.sumPriceTrest = dr["sumPriceTrest"].ToString();
                v.totalCost = dr["totalCost"].ToString();
                vp.Add(v);

            }

            return vp;

        }

        [WebMethod(true)]
        public static dynamic GetOpenFileBillById(int BILLNO)
        {

            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_All_DATA_BILLS"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("A_BILLNO", OracleDbType.Int32).Value = BILLNO;
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);

            List<FunAllDataBill> vp = new List<FunAllDataBill>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                FunAllDataBill v = new FunAllDataBill();
                v.OPEN_FILE_FEES = dr["OPEN_FILE_FEES"].ToString();
                v.BillTOTALPRICE = dr["TOTAL_PRICE"].ToString();
                v.PAYMODE = dr["PAY_MODE"].ToString();
                vp.Add(v);

            }

            return vp;


        }


        [WebMethod(true)]
        public static dynamic GetTransferBillById(int BILLNO)
        {

            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_All_DATA_BILLS"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("A_BILLNO", OracleDbType.Int32).Value = BILLNO;
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);

            List<FunAllDataBill> vp = new List<FunAllDataBill>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                FunAllDataBill v = new FunAllDataBill();
                v.TransFrom = dr["TransFrom"].ToString();
                v.Transto = dr["Transto"].ToString();
                v.PAYMODE = dr["PAY_MODE"].ToString();
                v.BillTOTALPRICE = dr["BRANCH_TRANSFER_FEES"].ToString();

                vp.Add(v);

            }

            return vp;


        }


        [WebMethod(true)]
        public static dynamic GetAdvanceBillById(int BILLNO)
        {

            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_All_DATA_BILLS"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("A_BILLNO", OracleDbType.Int32).Value = BILLNO;
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);

            List<FunAllDataBill> vp = new List<FunAllDataBill>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                FunAllDataBill v = new FunAllDataBill();
                v.AdvanceNo = dr["PAA_SEQ"].ToString();
                v.ACCOUNTBASE = dr["ACCOUNT_BASE"].ToString();
                v.ACCOUNTCREATIONDATE = dr["ACCOUNT_CREATION_DATE"].ToString();
                v.PAYMODE = dr["PAY_MODE"].ToString();
                v.BillTOTALPRICE = dr["TOTAL_PRICE"].ToString();
                vp.Add(v);

            }

            return vp;


        }


        [WebMethod(true)]
        public static dynamic GetRechargBillById(int BILLNO)
        {

            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_All_DATA_BILLS"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("A_BILLNO", OracleDbType.Int32).Value = BILLNO;
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);

            List<FunAllDataBill> vp = new List<FunAllDataBill>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                FunAllDataBill v = new FunAllDataBill();
                v.AdvanceNo = dr["PAA_SEQ"].ToString();
                v.ACCOUNTBASE = dr["ACCOUNT_BASE"].ToString();
                v.last_balance = dr["LAST__BALANCNCE"].ToString();
                v.rechargevalue = dr["RECHARGE_VALUE"].ToString();
                v.PAYMODE = dr["PAY_MODE"].ToString();
                v.BillTOTALPRICE = dr["TOTAL_PRICE"].ToString();
                vp.Add(v);

            }

            return vp;


        }


        [WebMethod(true)]
        public static void Removediscount(int BILLNO)
        {

            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            try
            {
                conn.Open();

                DateTime myDateTime = DateTime.Now;
                OracleCommand UpdateBranch = new OracleCommand("UPDATE BILL SET DISCOUNT_BILL='0'  WHERE BILL_NO = '" + BILLNO + "'  ", conn);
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
        public static void DeleteBill(int BILLNO)
        {

            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            try
            {
                conn.Open();

                DateTime myDateTime = DateTime.Now;
                OracleCommand UpdateBranch = new OracleCommand("DELETE FROM BILL WHERE BILL_NO = '" + BILLNO + "'  ", conn);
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
        public static void SubmitCNotes(string txtarea, int billId)
        {

            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            try
            {
                conn.Open();

                DateTime myDateTime = DateTime.Now;
                OracleCommand UpdateBranch = new OracleCommand("UPDATE BILL SET C_NOTE='" + txtarea + " " + HttpContext.Current.Session["NAME_Emp"].ToString() + " " + myDateTime + "'   WHERE BILL_NO = '" + billId + "'  ", conn);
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
        public static void RemoveInsurance(int Appt, string TREATMENTID)
        {

            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            try
            {
                conn.Open();

                DateTime myDateTime = DateTime.Now;
                OracleCommand UpdateBranch = new OracleCommand("UPDATE APPOINTMENT SET IP_SEQ=NULL,  IP_REAL_DISCOUNT=NULL,IP_COLLECTED_RATE=NULL,IS_INSURANCE='N',INSURANCE_INCLUDED_DATE=NULL  WHERE APPT_SEQ = '" + Appt + "'  ", conn);
                UpdateBranch.Connection = conn;
                UpdateBranch.CommandType = CommandType.Text;
                UpdateBranch.ExecuteNonQuery();

                OracleCommand UpdateAPPOINTMENT_TREAT = new OracleCommand("UPDATE APPOINTMENT_TREAT SET IS_INSURANCE='N' WHERE APPT_SEQ = '" + Appt + "'  ", conn);
                UpdateAPPOINTMENT_TREAT.Connection = conn;
                UpdateAPPOINTMENT_TREAT.CommandType = CommandType.Text;
                UpdateAPPOINTMENT_TREAT.ExecuteNonQuery();

                string[] numbers = TREATMENTID.Split(',');
                // string[] Price   = InsPrice.Split(',');
                foreach (var word in numbers)
                {

                    DataSet ds = new DataSet();
                    OracleCommand cmd = new OracleCommand("SELECT * FROM TREATMENTS  WHERE TREATMENT_ID ='" + word + "'   ", conn);
                    OracleDataAdapter adap = new OracleDataAdapter(cmd);
                    cmd.Connection = conn; //database connection
                    adap.Fill(ds);

                    string PriceIsur = ds.Tables[0].Rows[0]["TREATMENT_PRICE"].ToString();

                    OracleCommand INSERT = new OracleCommand("UPDATE APPOINTMENT_TREAT SET PRICE='" + PriceIsur + "',PRICE_AFTER_DISCOUNT='" + PriceIsur + "'  WHERE APPT_SEQ = '" + Appt + "' AND TREATMEANT_ID ='" + word + "'  ", conn);

                    INSERT.Connection = conn;
                    INSERT.CommandType = CommandType.Text;
                    INSERT.ExecuteNonQuery();

                }

                OracleCommand UpdateBILL = new OracleCommand("UPDATE BILL SET INCLUDED='N' WHERE APPT_SEQ = '" + Appt + "'  ", conn);
                UpdateBILL.Connection = conn;
                UpdateBILL.CommandType = CommandType.Text;
                UpdateBILL.ExecuteNonQuery();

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
        public static dynamic GetAmountReceivd(int APPT)
        {

            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;


            //  DateTime date = WebHelper.DateFormat(dt);

            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_AMOUNTRECEIVED"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("A_APPT", OracleDbType.Int32).Value = APPT;
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);

            List<FunPatientAdvance> vp = new List<FunPatientAdvance>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                FunPatientAdvance v = new FunPatientAdvance();
                v.TOTAL_PRICE = dr["TotalPaid"].ToString();

                vp.Add(v);

            }

            return vp;


        }


        [WebMethod(true)]
        public static dynamic gamayabypatient(int fileNo)
        {


            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_GAMAYACARDbypatient"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("P_PATIENT_ID", OracleDbType.Int32).Value = fileNo;
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);

            List<Fungamayabypatient> vp = new List<Fungamayabypatient>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                Fungamayabypatient v = new Fungamayabypatient();
                v.CardBALANCE = dr["CARD_BALANCE"].ToString() == "" ? dr["CARD_VALUE"].ToString() : dr["CARD_BALANCE"].ToString();
                v.CARD_NUMBER = dr["CARD_NUMBER"].ToString();
                vp.Add(v);

            }

            return vp;


        }




        [WebMethod(true)]
        public static void Carddiscount(int fileNo, decimal DisFromcard, decimal CardBalance, int BranchID, int BillID)
        {

            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            try
            {
                conn.Open();

                DateTime myDateTime = DateTime.Now;
                OracleCommand UpdateBranch = new OracleCommand("UPDATE GAMAYA_CARD SET CARD_BALANCE='" + (CardBalance - DisFromcard) + "'   WHERE PF_SEQ = '" + fileNo + "' AND TYPE = 'OPENA BALANCE'  ", conn);
                UpdateBranch.Connection = conn;
                UpdateBranch.CommandType = CommandType.Text;
                UpdateBranch.ExecuteNonQuery();

                string s = myDateTime.ToString("MM/dd/yyyy hh:mm:ss tt");

                OracleCommand INSERTAppt = new OracleCommand("INSERT INTO GAMAYA_CARD (PF_SEQ,CREATE_DATE,BRANCH_NO,CREATED_BY,TYPE,BILL_ID,AMOUNT) VALUES ('" + fileNo + "',to_date('" + s + "', 'MM/DD/YYYY hh:mi:ss am'),'" + BranchID + "','" + HttpContext.Current.Session["NAME_Emp"].ToString() + "','PAID BILL','" + BillID + "','" + DisFromcard + "' )");
                INSERTAppt.Connection = conn;
                INSERTAppt.CommandType = CommandType.Text;
                INSERTAppt.ExecuteNonQuery();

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