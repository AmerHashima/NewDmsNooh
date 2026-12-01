using NEWDMS.Appointment;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace NEWDMS.Doctors
{
    public partial class Consultation_Popup : System.Web.UI.Page
    {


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

        }

        public class FunPPOINTMENT_LAB
        {
            public string LabCode { get; set; }
            public string QTY { get; set; }
            public string Lab_Name { get; set; }
            public string REQUEST_NO { get; set; }
            public string DEAD_DATE { get; set; }
            public string Lab_Price { get; set; }
            public string CASHIER_NOTE { get; set; }
            public string LAB_NOTE { get; set; }
            public string REQUESTSTATUS { get; set; }
            public string PAYDATE { get; set; }
            public string treatmentName { get; set; }
            public string treatmentPrice { get; set; }
        }

        public class FunPatientAdvance
        {

            public string ACCBALANCE { get; set; }

        }
        public class Funlabphoto
        {

            public string PHOTOONE { get; set; } 
            public string PHOTOTWO { get; set; }
            public string PHOTOTHREE { get; set; }

        }


        ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
        protected void Page_Load(object sender, EventArgs e)
        {

        }



        [WebMethod(true)]
        public static dynamic GetAllOffers()
        {
            DataSet1TableAdapters.PRICE_OFFERSTableAdapter da = new DataSet1TableAdapters.PRICE_OFFERSTableAdapter();

            var doctors = da.GetPriceOffer().Where(a => a.BRANCH_NO == HttpContext.Current.Session["UserBranch"].ToString() && a.OFFER_E_DATE >= DateTime.Now && a.ACTIVE == "Y").Select(b => new
            {
                nameOffer = b.OFFER_DESC,
                OfferID = b.OFFER_ID,
                EndDate = b.OFFER_E_DATE.ToString("dd/MM/yyyy")
            });

            return doctors;
        }


        [WebMethod(true)]
        public static dynamic GetofferItems(string OFFERID)
        {
            DataSet1TableAdapters.PRICE_OFFERS_DETAILSTableAdapter da = new DataSet1TableAdapters.PRICE_OFFERS_DETAILSTableAdapter();
            DataSet1TableAdapters.TREATMENTSTableAdapter treat = new DataSet1TableAdapters.TREATMENTSTableAdapter();
            DataSet1TableAdapters.LAB_OPERATIONTableAdapter LAbName = new DataSet1TableAdapters.LAB_OPERATIONTableAdapter();
            DataSet1TableAdapters.QueriesTableAdapter Qu = new DataSet1TableAdapters.QueriesTableAdapter();



            var doctors = da.GetPriceOfferDetail().Where(a => a.OFFER_ID == OFFERID).Select(b => new
            {

                ID = b.TREATMENT_ID,
                LabNo = Qu.GetLapFeesForOffers(decimal.Parse(b.TREATMENT_ID.ToString())) == null ? "-1" : Qu.GetLapFeesForOffers(decimal.Parse(b.TREATMENT_ID.ToString())).ToString(),
                treatmentname = treat.GetAllTreatment().Where(d => d.TREATMENT_ID == b.TREATMENT_ID).FirstOrDefault().TREATMENT_DESC_ENG,
                OfferPrice = b.TREATMENT_PRICE,
                BeforPrice = treat.GetAllTreatment().Where(d => d.TREATMENT_ID == b.TREATMENT_ID).FirstOrDefault().TREATMENT_PRICE,
                code = treat.GetAllTreatment().Where(d => d.TREATMENT_ID == b.TREATMENT_ID).FirstOrDefault().TREATMENT_CODE,
                LabName = Qu.GetLAP_OPERATION_DESC_EN(decimal.Parse(b.TREATMENT_ID.ToString())),
                LabCode = Qu.Get_LAB_OPERATION_ID(decimal.Parse(b.TREATMENT_ID.ToString())),
                offertID = b.OFFER_ID

            });

            return doctors;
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
                v.Gender = dr["GENDER"].ToString() == "M" ? "Male" : dr["GENDER"].ToString() == "F" ? "Female" : dr["GENDER"].ToString() == "MK" ? "male Kid" : "Female Kid";
                vp.Add(v);

            }

            return vp;


        }


        [WebMethod(true)]
        public static dynamic Getlabphotobypatient(int fileNo)
        {

            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;


            //  DateTime date = WebHelper.DateFormat(dt);

            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_labphotobypatient"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("P_PATIENT_ID", OracleDbType.Int32).Value = fileNo;
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);

            List<Funlabphoto> vp = new List<Funlabphoto>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                Funlabphoto v = new Funlabphoto();
                v.PHOTOONE = dr["PHOTO_ONE"].ToString();
                v.PHOTOTWO = dr["PHOTO_TWO"].ToString();
                v.PHOTOTHREE = dr["PHOTO_THREE"].ToString();
                vp.Add(v);

            }

            return vp;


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

                vp.Add(v);

            }

            return vp;


        }

        public class FunCheck_Lab_Relate_To_Treadtment
        {
            public string LabCode { get; set; }
            public string REQUESTSTATUS { get; set; }
            public string QTY { get; set; }
            public string REQUESTNO { get; set; }

        }

        [WebMethod(true)]
        public static dynamic Check_Lab_Relate_To_Treadtment(int Lab, int FileNo)
        {
            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;


            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_Lab_Relate_To_Treadtment"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("Lab", OracleDbType.Int32).Value = Lab;
            cmd.Parameters.Add("appID", OracleDbType.Int32).Value = FileNo;
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);

            List<FunCheck_Lab_Relate_To_Treadtment> vp = new List<FunCheck_Lab_Relate_To_Treadtment>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                FunCheck_Lab_Relate_To_Treadtment v = new FunCheck_Lab_Relate_To_Treadtment();
                v.LabCode = dr["LabCode"].ToString();
                v.REQUESTSTATUS = dr["REQUESTSTATUS"].ToString();
                v.QTY = dr["QTY"].ToString();
                v.REQUESTNO = dr["REQUEST_NO"].ToString();
                vp.Add(v);
            }

            return vp;


        }


        [WebMethod(true)]
        public static dynamic LoadTreatments(int appID)
        {
            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;


            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_APPOINTMENT_TREAT"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("P_appID", OracleDbType.Int32).Value = appID;
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);

            List<FunPPOINTMENT_TREAT> vp = new List<FunPPOINTMENT_TREAT>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                FunPPOINTMENT_TREAT v = new FunPPOINTMENT_TREAT();
                v.Treat_No = dr["Treat_No"].ToString();
                v.Treat_Code = dr["Treat_Code"].ToString();
                v.TREATMENT_AMOUNT = dr["TREATMENT_AMOUNT"].ToString();
                v.Treat_Name = dr["Treat_Name"].ToString();
                v.PRICE = dr["PRICE"].ToString();
                v.CASHIERNOTE = dr["CASHIER_NOTE"].ToString();
                // v.PAYDATE = dr["PAY_DATE"].ToString();
                vp.Add(v);
            }



            return vp;


        }



        [WebMethod(true)]
        public static dynamic LoadCashierNot(int appID)
        {
            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;


            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_APPOINTMENT_TREAT"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("P_appID", OracleDbType.Int32).Value = appID;
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);

            List<FunPPOINTMENT_TREAT> vp = new List<FunPPOINTMENT_TREAT>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                FunPPOINTMENT_TREAT v = new FunPPOINTMENT_TREAT();
                v.CASHIERNOTE = dr["CASHIER_NOTE"].ToString();

                vp.Add(v);
            }



            return vp;


        }




        [WebMethod(true)]
        public static dynamic CHECK_TREAT_PAY(int appID)
        {
            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;
            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_CHECK_TREAT_PAY"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("P_appID", OracleDbType.Int32).Value = appID;
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);




            List<FunPPOINTMENT_TREAT> vp = new List<FunPPOINTMENT_TREAT>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                FunPPOINTMENT_TREAT v = new FunPPOINTMENT_TREAT();

                v.PAYDATE = dr["PAY_DATE"].ToString();
                v.PAIDDONE = dr["PAID_DONE"].ToString();
                v.LAB_REQUESTNO = dr["LAB_REQUEST_NO"].ToString();
                vp.Add(v);
            }


            return vp;




        }

        [WebMethod(true)]
        public static dynamic LoadLabs(int fileNo)
        {
            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;


            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_APPOINTMENT_LAB"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc

            cmd.Parameters.Add("P_PF_SEQ", OracleDbType.Int32).Value = fileNo;
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);

            List<FunPPOINTMENT_LAB> vp = new List<FunPPOINTMENT_LAB>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                FunPPOINTMENT_LAB v = new FunPPOINTMENT_LAB();
                v.LabCode = dr["LabCode"].ToString();
                v.QTY = dr["QTY"].ToString();
                v.Lab_Name = dr["Lab_Name"].ToString();
                v.REQUEST_NO = dr["REQUEST_NO"].ToString();
                v.DEAD_DATE = dr["DEAD_DATE"].ToString();
                v.Lab_Price = dr["Lab_Price"].ToString();
                v.CASHIER_NOTE = dr["CASHIER_NOTE"].ToString();
                v.LAB_NOTE = dr["LAB_NOTE"].ToString();
                v.REQUESTSTATUS = dr["REQUESTSTATUS"].ToString();
                v.PAYDATE = dr["PAY_DATE"].ToString();
                v.treatmentName = dr["treatmentName"].ToString();
                v.treatmentPrice = dr["treatmentPrice"].ToString();
                vp.Add(v);


            }



            return vp;


        }



        [WebMethod(true)]
        public static dynamic LoadLabsNotes(int fileNo)
        {
            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;


            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_APPOINTMENT_LAB"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc

            cmd.Parameters.Add("P_PF_SEQ", OracleDbType.Int32).Value = fileNo;
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);

            List<FunPPOINTMENT_LAB> vp = new List<FunPPOINTMENT_LAB>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                FunPPOINTMENT_LAB v = new FunPPOINTMENT_LAB();

                v.CASHIER_NOTE = dr["CASHIER_NOTE"].ToString();
                v.LAB_NOTE = dr["LAB_NOTE"].ToString();

                vp.Add(v);


            }



            return vp;


        }





        [WebMethod(true)]
        public static void AddTreatment(int appID, int treatmentID, int qty, decimal price, string OfferID, string LAbRequestNo)
        {
            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;


            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_GetDoctorIDFromAppt"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc

            cmd.Parameters.Add("A_APPT_SEQ", OracleDbType.Int32).Value = appID;
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);

            DataSet1TableAdapters.TREATMENTSTableAdapter TREAT = new DataSet1TableAdapters.TREATMENTSTableAdapter();

            var Cost = TREAT.GetAllTreatment().Where(a => a.TREATMENT_ID == treatmentID).FirstOrDefault().TREATMENT_COAST;
            // var LABOPERATIONID = TREAT.GetAllTreatment().Where(a => a.TREATMENT_ID == treatmentID).FirstOrDefault().LAB_OPERATION_ID;
            try
            {

                conn.Open();

                DataSet1TableAdapters.QueriesTableAdapter Qu = new DataSet1TableAdapters.QueriesTableAdapter();
                var APPTSEQ = Qu.GetMaxAppointmentNo().ToString();

                OracleCommand INSERTAppt = new OracleCommand("INSERT INTO APPOINTMENT_TREAT (APPT_SEQ,TREATMEANT_ID,TREATMENT_AMOUNT,PRICE,COST,DOC_ID,TREAT_DATE,IS_INSURANCE,PRICE_AFTER_DISCOUNT,LAB_REQUEST_NO,OFFER) VALUES ('" + appID + "','" + treatmentID + "','" + qty + "','" + price + "','" + Cost + "','" + ds.Tables[0].Rows[0]["EMP_ID"].ToString() + "',to_date('" + DateTime.Now.ToString("dd/MM/yyyy") + "','DD/MM/YYYY'),'N','" + price + "','" + LAbRequestNo + "','" + OfferID + "' )");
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



        [WebMethod(true)]
        public static void SaveTreatmentdelivery(int appID, int treatmentID, int qty, decimal price, string LAbRequestNo)
        {
            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_GetDoctorIDFromAppt"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc

            cmd.Parameters.Add("A_APPT_SEQ", OracleDbType.Int32).Value = appID;
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);

            DataSet1TableAdapters.TREATMENTSTableAdapter TREAT = new DataSet1TableAdapters.TREATMENTSTableAdapter();

            var Cost = TREAT.GetAllTreatment().Where(a => a.TREATMENT_ID == treatmentID).FirstOrDefault().TREATMENT_COAST;
            try
            {

                conn.Open();

                DataSet1TableAdapters.QueriesTableAdapter Qu = new DataSet1TableAdapters.QueriesTableAdapter();
                var APPTSEQ = Qu.GetMaxAppointmentNo().ToString();

                OracleCommand INSERTAppt = new OracleCommand("INSERT INTO APPOINTMENT_TREAT (APPT_SEQ,TREATMEANT_ID,TREATMENT_AMOUNT,PRICE,COST,DOC_ID,TREAT_DATE,IS_INSURANCE,PRICE_AFTER_DISCOUNT,LAB_REQUEST_NO) VALUES ('" + appID + "','" + treatmentID + "','" + qty + "','" + price + "','" + Cost + "','" + ds.Tables[0].Rows[0]["EMP_ID"].ToString() + "',to_date('" + DateTime.Now.ToString("dd/MM/yyyy") + "','DD/MM/YYYY'),'N','" + price + "','" + LAbRequestNo + "' )");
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



        [WebMethod(true)]
        public static void RemoveTreatment(int treatmentID, int appID)
        {

            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            try
            {
                conn.Open();

                DateTime myDateTime = DateTime.Now;
                OracleCommand UpdateBranch = new OracleCommand("DELETE FROM APPOINTMENT_TREAT  WHERE APPT_SEQ = '" + appID + "' AND TREATMEANT_ID = '" + treatmentID + "' ", conn);
                UpdateBranch.Connection = conn;
                UpdateBranch.CommandType = CommandType.Text;
                UpdateBranch.ExecuteNonQuery();


                DataSet ds = new DataSet();
                OracleCommand cmd = new OracleCommand();
                OracleDataAdapter adap = new OracleDataAdapter(cmd);
                cmd.Connection = conn; //database connection
                cmd.CommandText = "SP_APPOINTMENT_TREAT"; //  Stored procedure name
                cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
                cmd.Parameters.Add("P_appID", OracleDbType.Int32).Value = appID;
                cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
                adap.Fill(ds);

                if (ds.Tables[0].Rows.Count == 0)
                {
                    OracleCommand DeleteBill = new OracleCommand("DELETE FROM BILL  WHERE APPT_SEQ = '" + appID + "'  ", conn);
                    DeleteBill.Connection = conn;
                    DeleteBill.CommandType = CommandType.Text;
                    DeleteBill.ExecuteNonQuery();
                }

                //OracleCommand DeleteBill = new OracleCommand("DELETE FROM BILL  WHERE APPT_SEQ = '" + appID + "'  ", conn);
                //DeleteBill.Connection = conn;
                //DeleteBill.CommandType = CommandType.Text;
                //DeleteBill.ExecuteNonQuery();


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
        public static void AddLab(int labID, int FileNo, string fdate, int Branch, int qty, string cNotes, string notes, int appID, string red, string blue, string green)
        {
            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;
            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_GetDoctorIDFromAppt"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc

            cmd.Parameters.Add("A_APPT_SEQ", OracleDbType.Int32).Value = appID;
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);


            try
            {

                conn.Open();

                DataSet1TableAdapters.QueriesTableAdapter Qu = new DataSet1TableAdapters.QueriesTableAdapter();
                var LabREQUESTNO = Qu.GetMaxLab_REQUEST_NO().ToString();

                var myDateTime = DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt");
                //  DateTime fdateedate = WebHelper.DateTimeFormat(fdate);

                OracleCommand INSERTAppt = new OracleCommand("INSERT INTO LAB_REQUEST (REQUEST_NO,LAB_OPERATION_ID,DOC_ID,PF_SEQ,REQUEST_DATE,DEAD_DATE,REQUEST_STATUS,BRANCH_NO,QTY,DLIVERED,CASHIER_NOTE,LAB_CHANGE,LAB_NOTE,APPT_SEQ,DLIVERED_T,URGENT,DAY_ER,SHADE,SHADE2,SHADE3) VALUES ('"
                    + LabREQUESTNO + "','"
                    + labID + "','"
                    + ds.Tables[0].Rows[0]["EMP_ID"].ToString() + "','"
                    + FileNo + "',to_date('" + myDateTime + "', 'MM/DD/YYYY hh:mi:ss am'),to_date('" + fdate + "', 'MM/DD/YYYY hh:mi:ss am') ,'N','"
                    + Branch + "','"
                    + qty + "','N','"
                    + cNotes + "','N','"
                    + notes + "','"
                    + appID + "','N','N','0','"
                    + red + "','"
                    + blue + "','"
                    + green + "') ");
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

        [WebMethod(true)]
        public static void DeleteLab(int REQUESTNO)
        {

            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            try
            {
                conn.Open();

                DateTime myDateTime = DateTime.Now;
                OracleCommand UpdateBranch = new OracleCommand("DELETE FROM LAB_REQUEST  WHERE REQUEST_NO = '" + REQUESTNO + "'  ", conn);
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
        public static void UpdateAppStatus(string appID)
        {

            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            try
            {
                conn.Open();

                DateTime myDateTime = DateTime.Now;
                OracleCommand UpdateBranch = new OracleCommand("UPDATE APPOINTMENT SET STATUS='3'  WHERE APPT_SEQ = '" + appID + "'  ", conn);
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
        public static void SendTNote(string appID, string notes)
        {

            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            try
            {
                conn.Open();

                DateTime myDateTime = DateTime.Now;
                OracleCommand UpdateBranch = new OracleCommand("UPDATE APPOINTMENT_TREAT SET CASHIER_NOTE='" + notes + "'  WHERE APPT_SEQ = '" + appID + "'  ", conn);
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
        public static void UpdateAppStatusEmerg(string appID)
        {

            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            try
            {
                conn.Open();

                DateTime myDateTime = DateTime.Now;
                OracleCommand UpdateBranch = new OracleCommand("UPDATE APPOINTMENT SET STATUS='3'  WHERE APPT_SEQ = '" + appID + "'  ", conn);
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
        public static void UpdateLabToFinish(int LABREQUESTNO)
        {

            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            try
            {
                conn.Open();

                DateTime myDateTime = DateTime.Now;
                OracleCommand UpdateBranch = new OracleCommand("UPDATE LAB_REQUEST SET REQUEST_STATUS='F' , DLIVERED = 'Y'  WHERE REQUEST_NO = '" + LABREQUESTNO + "'  ", conn);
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

        protected void SaveUploads_Click(object sender, EventArgs e)
        {
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;
            try
            {

                conn.Open();

                string UploadCivil_strname = Path.GetFileName(Guid.NewGuid() + "_" + UploadLab_one.FileName.ToString());
                string fileExtension1 = Path.GetExtension(UploadCivil_strname);
                if (UploadCivil_strname != string.Empty)
                    UploadLab_one.PostedFile.SaveAs(Server.MapPath("../labphoto/") + UploadCivil_strname);


                string UploadInsurande_strname = Path.GetFileName(Guid.NewGuid() + "_" + UploadLab_two.FileName.ToString());
                string fileExtension2 = Path.GetExtension(UploadInsurande_strname);
                if (UploadInsurande_strname != string.Empty)
                    UploadLab_two.PostedFile.SaveAs(Server.MapPath("../labphoto/") + UploadInsurande_strname);

                string Uploadsurgery_strname = Path.GetFileName(Guid.NewGuid() + "_" + UploadLab_three.FileName.ToString());
                string fileExtension3 = Path.GetExtension(Uploadsurgery_strname);
                if (Uploadsurgery_strname != string.Empty)
                    UploadLab_three.PostedFile.SaveAs(Server.MapPath("../labphoto/") + Uploadsurgery_strname);




                OracleCommand INSERTVisit = new OracleCommand("INSERT INTO LABPHOTOSCASE (PATIENT_FILE,PHOTO_ONE,PHOTO_TWO,PHOTO_THREE) VALUES ('"
                    + HDDID.Value + "' , '"
                    + UploadCivil_strname + "','"
                    + UploadInsurande_strname + "','"
                    + Uploadsurgery_strname + "' )");

                INSERTVisit.Connection = conn;
                INSERTVisit.CommandType = CommandType.Text;
                INSERTVisit.ExecuteNonQuery();

                WebHelper.ShowMSG(this, "تم الحفظ بنجاح", "Data Saved Successfully", 1);


                HDDID.Value = "";


                // Clear();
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