using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.IO;
using System.Web;
using System.Web.Services;
using System.Linq;

namespace NEWDMS.Doctors
{
    public partial class TreatmentPlan : System.Web.UI.Page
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

        protected void Page_Load(object sender, EventArgs e)
        {

        }



        [WebMethod(true)]
        public static void AddTreatment(int appID, string ToothNO, int treatmentID, int qty, decimal price, decimal DocPrice, int PatientID
            , string ToothNOEimg18, string ToothNOEimg17, string ToothNOEimg16, string ToothNOEimg15, string ToothNOEimg14
            , string ToothNOEimg13, string ToothNOEimg12, string ToothNOEimg11, string ToothNOEimg21, string ToothNOEimg22
            , string ToothNOEimg23, string ToothNOEimg24, string ToothNOEimg25, string ToothNOEimg26, string ToothNOEimg27
            , string ToothNOEimg28, string ToothNOEimg51, string ToothNOEimg52, string ToothNOEimg53, string ToothNOEimg54
            , string ToothNOEimg55, string ToothNOEimg61, string ToothNOEimg62, string ToothNOEimg63, string ToothNOEimg64
            , string ToothNOEimg65, string ToothNOEimg81, string ToothNOEimg82, string ToothNOEimg83, string ToothNOEimg84
            , string ToothNOEimg85, string ToothNOEimg71, string ToothNOEimg72, string ToothNOEimg73, string ToothNOEimg74
            , string ToothNOEimg75, string ToothNOEimg41, string ToothNOEimg42, string ToothNOEimg43, string ToothNOEimg44
            , string ToothNOEimg45, string ToothNOEimg46, string ToothNOEimg47, string ToothNOEimg48, string ToothNOEimg31
            , string ToothNOEimg32, string ToothNOEimg33, string ToothNOEimg34, string ToothNOEimg35, string ToothNOEimg36
            , string ToothNOEimg37, string ToothNOEimg38, int LabID, int NoNeedTeeth)
        {
            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;


            try
            {

                conn.Open();

                if (NoNeedTeeth == 1)
                {
                    OracleCommand INSERTAppt = new OracleCommand("INSERT INTO TREATMENT_PLAN_DETAILS (TP_SEQ,TOOTHNO,TREATMENT_ID,QTY,PRICE,STATUS,PF_SEQ,DATEOFPLANTREADMENT,ISOFFER,LAB_PRICE,DOC_PRICE) VALUES ('"
                            + appID + "','' ,'"
                            + treatmentID + "','"
                            + qty + "','"
                            + price + "','"
                            + HttpContext.Current.Session["UserId"].ToString()
                            + "','"
                            + PatientID
                            + "',to_date('" + DateTime.Now.ToString("dd/MM/yyyy")
                            + "','DD/MM/YYYY'),'0','" + LabID + "','" + DocPrice + "' )");

                    INSERTAppt.Connection = conn;
                    INSERTAppt.CommandType = CommandType.Text;
                    INSERTAppt.ExecuteNonQuery();
                }
                else
                {



                    string[] numbers = ToothNO.Split(',');
                    foreach (var word in numbers)
                    {
                        if (ToothNOEimg18.ToString() == word)
                        {

                            OracleCommand INSERTAppt = new OracleCommand("INSERT INTO TREATMENT_PLAN_DETAILS (TP_SEQ,TOOTHNO,TREATMENT_ID,QTY,PRICE,STATUS,PF_SEQ,DATEOFPLANTREADMENT,ISOFFER,LAB_PRICE,DOC_PRICE) VALUES ('"
                                + appID + "','"
                                + ToothNOEimg18 + "' ,'"
                                + treatmentID + "','"
                                + qty + "','"
                                + price + "','"
                                + HttpContext.Current.Session["UserId"].ToString()
                                + "','"
                                + PatientID
                                + "',to_date('" + DateTime.Now.ToString("dd/MM/yyyy")
                                + "','DD/MM/YYYY'),'0','" + LabID + "','" + DocPrice + "' )");

                            INSERTAppt.Connection = conn;
                            INSERTAppt.CommandType = CommandType.Text;
                            INSERTAppt.ExecuteNonQuery();

                        }
                        else if (ToothNOEimg17.ToString() == word)
                        {
                            OracleCommand INSERTAppt = new OracleCommand("INSERT INTO TREATMENT_PLAN_DETAILS (TP_SEQ,TOOTHNO,TREATMENT_ID,QTY,PRICE,STATUS,PF_SEQ,DATEOFPLANTREADMENT,ISOFFER,LAB_PRICE,DOC_PRICE) VALUES ('"
                           + appID + "','"
                           + ToothNOEimg17 + "' ,'"
                           + treatmentID + "','"
                           + qty + "','"
                           + price + "','"
                           + HttpContext.Current.Session["UserId"].ToString()
                           + "','"
                           + PatientID
                           + "',to_date('" + DateTime.Now.ToString("dd/MM/yyyy")
                           + "','DD/MM/YYYY'),'0','" + LabID + "','" + DocPrice + "' )");
                            INSERTAppt.Connection = conn;
                            INSERTAppt.CommandType = CommandType.Text;
                            INSERTAppt.ExecuteNonQuery();
                        }
                        else if (ToothNOEimg16.ToString() == word)
                        {
                            OracleCommand INSERTAppt = new OracleCommand("INSERT INTO TREATMENT_PLAN_DETAILS (TP_SEQ,TOOTHNO,TREATMENT_ID,QTY,PRICE,STATUS,PF_SEQ,DATEOFPLANTREADMENT,ISOFFER,LAB_PRICE,DOC_PRICE) VALUES ('"
                           + appID + "','"
                           + ToothNOEimg16 + "' ,'"
                           + treatmentID + "','"
                           + qty + "','"
                           + price + "','"
                           + HttpContext.Current.Session["UserId"].ToString()
                           + "','"
                           + PatientID
                           + "',to_date('" + DateTime.Now.ToString("dd/MM/yyyy")
                           + "','DD/MM/YYYY'),'0','" + LabID + "','" + DocPrice + "' )");
                            INSERTAppt.Connection = conn;
                            INSERTAppt.CommandType = CommandType.Text;
                            INSERTAppt.ExecuteNonQuery();
                        }
                        else if (ToothNOEimg15.ToString() == word)
                        {
                            OracleCommand INSERTAppt = new OracleCommand("INSERT INTO TREATMENT_PLAN_DETAILS (TP_SEQ,TOOTHNO,TREATMENT_ID,QTY,PRICE,STATUS,PF_SEQ,DATEOFPLANTREADMENT,ISOFFER,LAB_PRICE,DOC_PRICE) VALUES ('"
                           + appID + "','"
                           + ToothNOEimg15 + "' ,'"
                           + treatmentID + "','"
                           + qty + "','"
                           + price + "','"
                           + HttpContext.Current.Session["UserId"].ToString()
                           + "','"
                           + PatientID
                           + "',to_date('" + DateTime.Now.ToString("dd/MM/yyyy")
                           + "','DD/MM/YYYY'),'0','" + LabID + "','" + DocPrice + "' )");
                            INSERTAppt.Connection = conn;
                            INSERTAppt.CommandType = CommandType.Text;
                            INSERTAppt.ExecuteNonQuery();
                        }
                        else if (ToothNOEimg14.ToString() == word)
                        {
                            OracleCommand INSERTAppt = new OracleCommand("INSERT INTO TREATMENT_PLAN_DETAILS (TP_SEQ,TOOTHNO,TREATMENT_ID,QTY,PRICE,STATUS,PF_SEQ,DATEOFPLANTREADMENT,ISOFFER,LAB_PRICE,DOC_PRICE) VALUES ('"
                           + appID + "','"
                           + ToothNOEimg14 + "' ,'"
                           + treatmentID + "','"
                           + qty + "','"
                           + price + "','"
                           + HttpContext.Current.Session["UserId"].ToString()
                           + "','"
                           + PatientID
                           + "',to_date('" + DateTime.Now.ToString("dd/MM/yyyy")
                           + "','DD/MM/YYYY'),'0','" + LabID + "','" + DocPrice + "' )");
                            INSERTAppt.Connection = conn;
                            INSERTAppt.CommandType = CommandType.Text;
                            INSERTAppt.ExecuteNonQuery();
                        }
                        else if (ToothNOEimg13.ToString() == word)
                        {
                            OracleCommand INSERTAppt = new OracleCommand("INSERT INTO TREATMENT_PLAN_DETAILS (TP_SEQ,TOOTHNO,TREATMENT_ID,QTY,PRICE,STATUS,PF_SEQ,DATEOFPLANTREADMENT,ISOFFER,LAB_PRICE,DOC_PRICE) VALUES ('"
                           + appID + "','"
                           + ToothNOEimg13 + "' ,'"
                           + treatmentID + "','"
                           + qty + "','"
                           + price + "','"
                           + HttpContext.Current.Session["UserId"].ToString()
                           + "','"
                           + PatientID
                           + "',to_date('" + DateTime.Now.ToString("dd/MM/yyyy")
                           + "','DD/MM/YYYY'),'0','" + LabID + "','" + DocPrice + "' )");
                            INSERTAppt.Connection = conn;
                            INSERTAppt.CommandType = CommandType.Text;
                            INSERTAppt.ExecuteNonQuery();
                        }
                        else if (ToothNOEimg12.ToString() == word)
                        {
                            OracleCommand INSERTAppt = new OracleCommand("INSERT INTO TREATMENT_PLAN_DETAILS (TP_SEQ,TOOTHNO,TREATMENT_ID,QTY,PRICE,STATUS,PF_SEQ,DATEOFPLANTREADMENT,ISOFFER,LAB_PRICE,DOC_PRICE) VALUES ('"
                           + appID + "','"
                           + ToothNOEimg12 + "' ,'"
                           + treatmentID + "','"
                           + qty + "','"
                           + price + "','"
                           + HttpContext.Current.Session["UserId"].ToString()
                           + "','"
                           + PatientID
                           + "',to_date('" + DateTime.Now.ToString("dd/MM/yyyy")
                           + "','DD/MM/YYYY'),'0','" + LabID + "','" + DocPrice + "' )");
                            INSERTAppt.Connection = conn;
                            INSERTAppt.CommandType = CommandType.Text;
                            INSERTAppt.ExecuteNonQuery();
                        }
                        else if (ToothNOEimg11.ToString() == word)
                        {
                            OracleCommand INSERTAppt = new OracleCommand("INSERT INTO TREATMENT_PLAN_DETAILS (TP_SEQ,TOOTHNO,TREATMENT_ID,QTY,PRICE,STATUS,PF_SEQ,DATEOFPLANTREADMENT,ISOFFER,LAB_PRICE,DOC_PRICE) VALUES ('"
                           + appID + "','"
                           + ToothNOEimg11 + "' ,'"
                           + treatmentID + "','"
                           + qty + "','"
                           + price + "','"
                           + HttpContext.Current.Session["UserId"].ToString()
                           + "','"
                           + PatientID
                           + "',to_date('" + DateTime.Now.ToString("dd/MM/yyyy")
                           + "','DD/MM/YYYY'),'0','" + LabID + "','" + DocPrice + "' )");
                            INSERTAppt.Connection = conn;
                            INSERTAppt.CommandType = CommandType.Text;
                            INSERTAppt.ExecuteNonQuery();
                        }
                        else if (ToothNOEimg21.ToString() == word)
                        {
                            OracleCommand INSERTAppt = new OracleCommand("INSERT INTO TREATMENT_PLAN_DETAILS (TP_SEQ,TOOTHNO,TREATMENT_ID,QTY,PRICE,STATUS,PF_SEQ,DATEOFPLANTREADMENT,ISOFFER,LAB_PRICE,DOC_PRICE) VALUES ('"
                           + appID + "','"
                           + ToothNOEimg21 + "' ,'"
                           + treatmentID + "','"
                           + qty + "','"
                           + price + "','"
                           + HttpContext.Current.Session["UserId"].ToString()
                           + "','"
                           + PatientID
                           + "',to_date('" + DateTime.Now.ToString("dd/MM/yyyy")
                           + "','DD/MM/YYYY'),'0','" + LabID + "','" + DocPrice + "' )");
                            INSERTAppt.Connection = conn;
                            INSERTAppt.CommandType = CommandType.Text;
                            INSERTAppt.ExecuteNonQuery();
                        }
                        else if (ToothNOEimg22.ToString() == word)
                        {
                            OracleCommand INSERTAppt = new OracleCommand("INSERT INTO TREATMENT_PLAN_DETAILS (TP_SEQ,TOOTHNO,TREATMENT_ID,QTY,PRICE,STATUS,PF_SEQ,DATEOFPLANTREADMENT,ISOFFER,LAB_PRICE,DOC_PRICE) VALUES ('"
                           + appID + "','"
                           + ToothNOEimg22 + "' ,'"
                           + treatmentID + "','"
                           + qty + "','"
                           + price + "','"
                           + HttpContext.Current.Session["UserId"].ToString()
                           + "','"
                           + PatientID
                           + "',to_date('" + DateTime.Now.ToString("dd/MM/yyyy")
                           + "','DD/MM/YYYY'),'0','" + LabID + "','" + DocPrice + "' )");
                            INSERTAppt.Connection = conn;
                            INSERTAppt.CommandType = CommandType.Text;
                            INSERTAppt.ExecuteNonQuery();
                        }
                        else if (ToothNOEimg23.ToString() == word)
                        {
                            OracleCommand INSERTAppt = new OracleCommand("INSERT INTO TREATMENT_PLAN_DETAILS (TP_SEQ,TOOTHNO,TREATMENT_ID,QTY,PRICE,STATUS,PF_SEQ,DATEOFPLANTREADMENT,ISOFFER,LAB_PRICE,DOC_PRICE) VALUES ('"
                           + appID + "','"
                           + ToothNOEimg23 + "' ,'"
                           + treatmentID + "','"
                           + qty + "','"
                           + price + "','"
                           + HttpContext.Current.Session["UserId"].ToString()
                           + "','"
                           + PatientID
                           + "',to_date('" + DateTime.Now.ToString("dd/MM/yyyy")
                           + "','DD/MM/YYYY'),'0','" + LabID + "','" + DocPrice + "' )");
                            INSERTAppt.Connection = conn;
                            INSERTAppt.CommandType = CommandType.Text;
                            INSERTAppt.ExecuteNonQuery();
                        }
                        else if (ToothNOEimg24.ToString() == word)
                        {
                            OracleCommand INSERTAppt = new OracleCommand("INSERT INTO TREATMENT_PLAN_DETAILS (TP_SEQ,TOOTHNO,TREATMENT_ID,QTY,PRICE,STATUS,PF_SEQ,DATEOFPLANTREADMENT,ISOFFER,LAB_PRICE,DOC_PRICE) VALUES ('"
                           + appID + "','"
                           + ToothNOEimg24 + "' ,'"
                           + treatmentID + "','"
                           + qty + "','"
                           + price + "','"
                           + HttpContext.Current.Session["UserId"].ToString()
                           + "','"
                           + PatientID
                           + "',to_date('" + DateTime.Now.ToString("dd/MM/yyyy")
                           + "','DD/MM/YYYY'),'0','" + LabID + "','" + DocPrice + "' )");
                            INSERTAppt.Connection = conn;
                            INSERTAppt.CommandType = CommandType.Text;
                            INSERTAppt.ExecuteNonQuery();
                        }
                        else if (ToothNOEimg25.ToString() == word)
                        {
                            OracleCommand INSERTAppt = new OracleCommand("INSERT INTO TREATMENT_PLAN_DETAILS (TP_SEQ,TOOTHNO,TREATMENT_ID,QTY,PRICE,STATUS,PF_SEQ,DATEOFPLANTREADMENT,ISOFFER,LAB_PRICE,DOC_PRICE) VALUES ('"
                           + appID + "','"
                           + ToothNOEimg25 + "' ,'"
                           + treatmentID + "','"
                           + qty + "','"
                           + price + "','"
                           + HttpContext.Current.Session["UserId"].ToString()
                           + "','"
                           + PatientID
                           + "',to_date('" + DateTime.Now.ToString("dd/MM/yyyy")
                           + "','DD/MM/YYYY'),'0','" + LabID + "','" + DocPrice + "' )");
                            INSERTAppt.Connection = conn;
                            INSERTAppt.CommandType = CommandType.Text;
                            INSERTAppt.ExecuteNonQuery();
                        }
                        else if (ToothNOEimg26.ToString() == word)
                        {
                            OracleCommand INSERTAppt = new OracleCommand("INSERT INTO TREATMENT_PLAN_DETAILS (TP_SEQ,TOOTHNO,TREATMENT_ID,QTY,PRICE,STATUS,PF_SEQ,DATEOFPLANTREADMENT,ISOFFER,LAB_PRICE,DOC_PRICE) VALUES ('"
                           + appID + "','"
                           + ToothNOEimg26 + "' ,'"
                           + treatmentID + "','"
                           + qty + "','"
                           + price + "','"
                           + HttpContext.Current.Session["UserId"].ToString()
                           + "','"
                           + PatientID
                           + "',to_date('" + DateTime.Now.ToString("dd/MM/yyyy")
                           + "','DD/MM/YYYY'),'0','" + LabID + "','" + DocPrice + "' )");
                            INSERTAppt.Connection = conn;
                            INSERTAppt.CommandType = CommandType.Text;
                            INSERTAppt.ExecuteNonQuery();
                        }
                        else if (ToothNOEimg27.ToString() == word)
                        {
                            OracleCommand INSERTAppt = new OracleCommand("INSERT INTO TREATMENT_PLAN_DETAILS (TP_SEQ,TOOTHNO,TREATMENT_ID,QTY,PRICE,STATUS,PF_SEQ,DATEOFPLANTREADMENT,ISOFFER,LAB_PRICE,DOC_PRICE) VALUES ('"
                           + appID + "','"
                           + ToothNOEimg27 + "' ,'"
                           + treatmentID + "','"
                           + qty + "','"
                           + price + "','"
                           + HttpContext.Current.Session["UserId"].ToString()
                           + "','"
                           + PatientID
                           + "',to_date('" + DateTime.Now.ToString("dd/MM/yyyy")
                           + "','DD/MM/YYYY'),'0','" + LabID + "','" + DocPrice + "' )");
                            INSERTAppt.Connection = conn;
                            INSERTAppt.CommandType = CommandType.Text;
                            INSERTAppt.ExecuteNonQuery();
                        }
                        else if (ToothNOEimg28.ToString() == word)
                        {
                            OracleCommand INSERTAppt = new OracleCommand("INSERT INTO TREATMENT_PLAN_DETAILS (TP_SEQ,TOOTHNO,TREATMENT_ID,QTY,PRICE,STATUS,PF_SEQ,DATEOFPLANTREADMENT,ISOFFER,LAB_PRICE,DOC_PRICE) VALUES ('"
                           + appID + "','"
                           + ToothNOEimg28 + "' ,'"
                           + treatmentID + "','"
                           + qty + "','"
                           + price + "','"
                           + HttpContext.Current.Session["UserId"].ToString()
                           + "','"
                           + PatientID
                           + "',to_date('" + DateTime.Now.ToString("dd/MM/yyyy")
                           + "','DD/MM/YYYY'),'0','" + LabID + "','" + DocPrice + "' )");
                            INSERTAppt.Connection = conn;
                            INSERTAppt.CommandType = CommandType.Text;
                            INSERTAppt.ExecuteNonQuery();
                        }
                        else if (ToothNOEimg55.ToString() == word)
                        {
                            OracleCommand INSERTAppt = new OracleCommand("INSERT INTO TREATMENT_PLAN_DETAILS (TP_SEQ,TOOTHNO,TREATMENT_ID,QTY,PRICE,STATUS,PF_SEQ,DATEOFPLANTREADMENT,ISOFFER,LAB_PRICE,DOC_PRICE) VALUES ('"
                           + appID + "','"
                           + ToothNOEimg55 + "' ,'"
                           + treatmentID + "','"
                           + qty + "','"
                           + price + "','"
                           + HttpContext.Current.Session["UserId"].ToString()
                           + "','"
                           + PatientID
                           + "',to_date('" + DateTime.Now.ToString("dd/MM/yyyy")
                           + "','DD/MM/YYYY'),'0','" + LabID + "','" + DocPrice + "' )");
                            INSERTAppt.Connection = conn;
                            INSERTAppt.CommandType = CommandType.Text;
                            INSERTAppt.ExecuteNonQuery();
                        }
                        else if (ToothNOEimg54.ToString() == word)
                        {
                            OracleCommand INSERTAppt = new OracleCommand("INSERT INTO TREATMENT_PLAN_DETAILS (TP_SEQ,TOOTHNO,TREATMENT_ID,QTY,PRICE,STATUS,PF_SEQ,DATEOFPLANTREADMENT,ISOFFER,LAB_PRICE,DOC_PRICE) VALUES ('"
                           + appID + "','"
                           + ToothNOEimg54 + "' ,'"
                           + treatmentID + "','"
                           + qty + "','"
                           + price + "','"
                           + HttpContext.Current.Session["UserId"].ToString()
                           + "','"
                           + PatientID
                           + "',to_date('" + DateTime.Now.ToString("dd/MM/yyyy")
                           + "','DD/MM/YYYY'),'0','" + LabID + "','" + DocPrice + "' )");
                            INSERTAppt.Connection = conn;
                            INSERTAppt.CommandType = CommandType.Text;
                            INSERTAppt.ExecuteNonQuery();
                        }
                        else if (ToothNOEimg53.ToString() == word)
                        {
                            OracleCommand INSERTAppt = new OracleCommand("INSERT INTO TREATMENT_PLAN_DETAILS (TP_SEQ,TOOTHNO,TREATMENT_ID,QTY,PRICE,STATUS,PF_SEQ,DATEOFPLANTREADMENT,ISOFFER,LAB_PRICE,DOC_PRICE) VALUES ('"
                           + appID + "','"
                           + ToothNOEimg53 + "' ,'"
                           + treatmentID + "','"
                           + qty + "','"
                           + price + "','"
                           + HttpContext.Current.Session["UserId"].ToString()
                           + "','"
                           + PatientID
                           + "',to_date('" + DateTime.Now.ToString("dd/MM/yyyy")
                           + "','DD/MM/YYYY'),'0','" + LabID + "','" + DocPrice + "' )");
                            INSERTAppt.Connection = conn;
                            INSERTAppt.CommandType = CommandType.Text;
                            INSERTAppt.ExecuteNonQuery();
                        }
                        else if (ToothNOEimg52.ToString() == word)
                        {
                            OracleCommand INSERTAppt = new OracleCommand("INSERT INTO TREATMENT_PLAN_DETAILS (TP_SEQ,TOOTHNO,TREATMENT_ID,QTY,PRICE,STATUS,PF_SEQ,DATEOFPLANTREADMENT,ISOFFER,LAB_PRICE,DOC_PRICE) VALUES ('"
                           + appID + "','"
                           + ToothNOEimg52 + "' ,'"
                           + treatmentID + "','"
                           + qty + "','"
                           + price + "','"
                           + HttpContext.Current.Session["UserId"].ToString()
                           + "','"
                           + PatientID
                           + "',to_date('" + DateTime.Now.ToString("dd/MM/yyyy")
                           + "','DD/MM/YYYY'),'0','" + LabID + "','" + DocPrice + "' )");
                            INSERTAppt.Connection = conn;
                            INSERTAppt.CommandType = CommandType.Text;
                            INSERTAppt.ExecuteNonQuery();
                        }
                        else if (ToothNOEimg51.ToString() == word)
                        {
                            OracleCommand INSERTAppt = new OracleCommand("INSERT INTO TREATMENT_PLAN_DETAILS (TP_SEQ,TOOTHNO,TREATMENT_ID,QTY,PRICE,STATUS,PF_SEQ,DATEOFPLANTREADMENT,ISOFFER,LAB_PRICE,DOC_PRICE) VALUES ('"
                           + appID + "','"
                           + ToothNOEimg51 + "' ,'"
                           + treatmentID + "','"
                           + qty + "','"
                           + price + "','"
                           + HttpContext.Current.Session["UserId"].ToString()
                           + "','"
                           + PatientID
                           + "',to_date('" + DateTime.Now.ToString("dd/MM/yyyy")
                           + "','DD/MM/YYYY'),'0','" + LabID + "','" + DocPrice + "' )");
                            INSERTAppt.Connection = conn;
                            INSERTAppt.CommandType = CommandType.Text;
                            INSERTAppt.ExecuteNonQuery();
                        }
                        else if (ToothNOEimg61.ToString() == word)
                        {
                            OracleCommand INSERTAppt = new OracleCommand("INSERT INTO TREATMENT_PLAN_DETAILS (TP_SEQ,TOOTHNO,TREATMENT_ID,QTY,PRICE,STATUS,PF_SEQ,DATEOFPLANTREADMENT,ISOFFER,LAB_PRICE,DOC_PRICE) VALUES ('"
                           + appID + "','"
                           + ToothNOEimg61 + "' ,'"
                           + treatmentID + "','"
                           + qty + "','"
                           + price + "','"
                           + HttpContext.Current.Session["UserId"].ToString()
                           + "','"
                           + PatientID
                           + "',to_date('" + DateTime.Now.ToString("dd/MM/yyyy")
                           + "','DD/MM/YYYY'),'0','" + LabID + "','" + DocPrice + "' )");
                            INSERTAppt.Connection = conn;
                            INSERTAppt.CommandType = CommandType.Text;
                            INSERTAppt.ExecuteNonQuery();
                        }
                        else if (ToothNOEimg62.ToString() == word)
                        {
                            OracleCommand INSERTAppt = new OracleCommand("INSERT INTO TREATMENT_PLAN_DETAILS (TP_SEQ,TOOTHNO,TREATMENT_ID,QTY,PRICE,STATUS,PF_SEQ,DATEOFPLANTREADMENT,ISOFFER,LAB_PRICE,DOC_PRICE) VALUES ('"
                           + appID + "','"
                           + ToothNOEimg62 + "' ,'"
                           + treatmentID + "','"
                           + qty + "','"
                           + price + "','"
                           + HttpContext.Current.Session["UserId"].ToString()
                           + "','"
                           + PatientID
                           + "',to_date('" + DateTime.Now.ToString("dd/MM/yyyy")
                           + "','DD/MM/YYYY'),'0','" + LabID + "','" + DocPrice + "' )");
                            INSERTAppt.Connection = conn;
                            INSERTAppt.CommandType = CommandType.Text;
                            INSERTAppt.ExecuteNonQuery();
                        }
                        else if (ToothNOEimg63.ToString() == word)
                        {
                            OracleCommand INSERTAppt = new OracleCommand("INSERT INTO TREATMENT_PLAN_DETAILS (TP_SEQ,TOOTHNO,TREATMENT_ID,QTY,PRICE,STATUS,PF_SEQ,DATEOFPLANTREADMENT,ISOFFER,LAB_PRICE,DOC_PRICE) VALUES ('"
                           + appID + "','"
                           + ToothNOEimg63 + "' ,'"
                           + treatmentID + "','"
                           + qty + "','"
                           + price + "','"
                           + HttpContext.Current.Session["UserId"].ToString()
                           + "','"
                           + PatientID
                           + "',to_date('" + DateTime.Now.ToString("dd/MM/yyyy")
                           + "','DD/MM/YYYY'),'0','" + LabID + "','" + DocPrice + "' )");
                            INSERTAppt.Connection = conn;
                            INSERTAppt.CommandType = CommandType.Text;
                            INSERTAppt.ExecuteNonQuery();
                        }
                        else if (ToothNOEimg64.ToString() == word)
                        {
                            OracleCommand INSERTAppt = new OracleCommand("INSERT INTO TREATMENT_PLAN_DETAILS (TP_SEQ,TOOTHNO,TREATMENT_ID,QTY,PRICE,STATUS,PF_SEQ,DATEOFPLANTREADMENT,ISOFFER,LAB_PRICE,DOC_PRICE) VALUES ('"
                           + appID + "','"
                           + ToothNOEimg64 + "' ,'"
                           + treatmentID + "','"
                           + qty + "','"
                           + price + "','"
                           + HttpContext.Current.Session["UserId"].ToString()
                           + "','"
                           + PatientID
                           + "',to_date('" + DateTime.Now.ToString("dd/MM/yyyy")
                           + "','DD/MM/YYYY'),'0','" + LabID + "','" + DocPrice + "' )");
                            INSERTAppt.Connection = conn;
                            INSERTAppt.CommandType = CommandType.Text;
                            INSERTAppt.ExecuteNonQuery();
                        }
                        else if (ToothNOEimg65.ToString() == word)
                        {
                            OracleCommand INSERTAppt = new OracleCommand("INSERT INTO TREATMENT_PLAN_DETAILS (TP_SEQ,TOOTHNO,TREATMENT_ID,QTY,PRICE,STATUS,PF_SEQ,DATEOFPLANTREADMENT,ISOFFER,LAB_PRICE,DOC_PRICE) VALUES ('"
                           + appID + "','"
                           + ToothNOEimg65 + "' ,'"
                           + treatmentID + "','"
                           + qty + "','"
                           + price + "','"
                           + HttpContext.Current.Session["UserId"].ToString()
                           + "','"
                           + PatientID
                           + "',to_date('" + DateTime.Now.ToString("dd/MM/yyyy")
                           + "','DD/MM/YYYY'),'0','" + LabID + "','" + DocPrice + "' )");
                            INSERTAppt.Connection = conn;
                            INSERTAppt.CommandType = CommandType.Text;
                            INSERTAppt.ExecuteNonQuery();
                        }
                        else if (ToothNOEimg85.ToString() == word)
                        {
                            OracleCommand INSERTAppt = new OracleCommand("INSERT INTO TREATMENT_PLAN_DETAILS (TP_SEQ,TOOTHNO,TREATMENT_ID,QTY,PRICE,STATUS,PF_SEQ,DATEOFPLANTREADMENT,ISOFFER,LAB_PRICE,DOC_PRICE) VALUES ('"
                           + appID + "','"
                           + ToothNOEimg85 + "' ,'"
                           + treatmentID + "','"
                           + qty + "','"
                           + price + "','"
                           + HttpContext.Current.Session["UserId"].ToString()
                           + "','"
                           + PatientID
                           + "',to_date('" + DateTime.Now.ToString("dd/MM/yyyy")
                           + "','DD/MM/YYYY'),'0','" + LabID + "','" + DocPrice + "' )");
                            INSERTAppt.Connection = conn;
                            INSERTAppt.CommandType = CommandType.Text;
                            INSERTAppt.ExecuteNonQuery();
                        }
                        else if (ToothNOEimg84.ToString() == word)
                        {
                            OracleCommand INSERTAppt = new OracleCommand("INSERT INTO TREATMENT_PLAN_DETAILS (TP_SEQ,TOOTHNO,TREATMENT_ID,QTY,PRICE,STATUS,PF_SEQ,DATEOFPLANTREADMENT,ISOFFER,LAB_PRICE,DOC_PRICE) VALUES ('"
                           + appID + "','"
                           + ToothNOEimg84 + "' ,'"
                           + treatmentID + "','"
                           + qty + "','"
                           + price + "','"
                           + HttpContext.Current.Session["UserId"].ToString()
                           + "','"
                           + PatientID
                           + "',to_date('" + DateTime.Now.ToString("dd/MM/yyyy")
                           + "','DD/MM/YYYY'),'0','" + LabID + "','" + DocPrice + "' )");
                            INSERTAppt.Connection = conn;
                            INSERTAppt.CommandType = CommandType.Text;
                            INSERTAppt.ExecuteNonQuery();
                        }
                        else if (ToothNOEimg83.ToString() == word)
                        {
                            OracleCommand INSERTAppt = new OracleCommand("INSERT INTO TREATMENT_PLAN_DETAILS (TP_SEQ,TOOTHNO,TREATMENT_ID,QTY,PRICE,STATUS,PF_SEQ,DATEOFPLANTREADMENT,ISOFFER,LAB_PRICE,DOC_PRICE) VALUES ('"
                           + appID + "','"
                           + ToothNOEimg83 + "' ,'"
                           + treatmentID + "','"
                           + qty + "','"
                           + price + "','"
                           + HttpContext.Current.Session["UserId"].ToString()
                           + "','"
                           + PatientID
                           + "',to_date('" + DateTime.Now.ToString("dd/MM/yyyy")
                           + "','DD/MM/YYYY'),'0','" + LabID + "','" + DocPrice + "' )");
                            INSERTAppt.Connection = conn;
                            INSERTAppt.CommandType = CommandType.Text;
                            INSERTAppt.ExecuteNonQuery();
                        }
                        else if (ToothNOEimg82.ToString() == word)
                        {
                            OracleCommand INSERTAppt = new OracleCommand("INSERT INTO TREATMENT_PLAN_DETAILS (TP_SEQ,TOOTHNO,TREATMENT_ID,QTY,PRICE,STATUS,PF_SEQ,DATEOFPLANTREADMENT,ISOFFER,LAB_PRICE,DOC_PRICE) VALUES ('"
                           + appID + "','"
                           + ToothNOEimg82 + "' ,'"
                           + treatmentID + "','"
                           + qty + "','"
                           + price + "','"
                           + HttpContext.Current.Session["UserId"].ToString()
                           + "','"
                           + PatientID
                           + "',to_date('" + DateTime.Now.ToString("dd/MM/yyyy")
                           + "','DD/MM/YYYY'),'0','" + LabID + "','" + DocPrice + "' )");
                            INSERTAppt.Connection = conn;
                            INSERTAppt.CommandType = CommandType.Text;
                            INSERTAppt.ExecuteNonQuery();
                        }
                        else if (ToothNOEimg81.ToString() == word)
                        {
                            OracleCommand INSERTAppt = new OracleCommand("INSERT INTO TREATMENT_PLAN_DETAILS (TP_SEQ,TOOTHNO,TREATMENT_ID,QTY,PRICE,STATUS,PF_SEQ,DATEOFPLANTREADMENT,ISOFFER,LAB_PRICE,DOC_PRICE) VALUES ('"
                           + appID + "','"
                           + ToothNOEimg81 + "' ,'"
                           + treatmentID + "','"
                           + qty + "','"
                           + price + "','"
                           + HttpContext.Current.Session["UserId"].ToString()
                           + "','"
                           + PatientID
                           + "',to_date('" + DateTime.Now.ToString("dd/MM/yyyy")
                           + "','DD/MM/YYYY'),'0','" + LabID + "','" + DocPrice + "' )");
                            INSERTAppt.Connection = conn;
                            INSERTAppt.CommandType = CommandType.Text;
                            INSERTAppt.ExecuteNonQuery();
                        }
                        else if (ToothNOEimg71.ToString() == word)
                        {
                            OracleCommand INSERTAppt = new OracleCommand("INSERT INTO TREATMENT_PLAN_DETAILS (TP_SEQ,TOOTHNO,TREATMENT_ID,QTY,PRICE,STATUS,PF_SEQ,DATEOFPLANTREADMENT,ISOFFER,LAB_PRICE,DOC_PRICE) VALUES ('"
                           + appID + "','"
                           + ToothNOEimg71 + "' ,'"
                           + treatmentID + "','"
                           + qty + "','"
                           + price + "','"
                           + HttpContext.Current.Session["UserId"].ToString()
                           + "','"
                           + PatientID
                           + "',to_date('" + DateTime.Now.ToString("dd/MM/yyyy")
                           + "','DD/MM/YYYY'),'0','" + LabID + "','" + DocPrice + "' )");
                            INSERTAppt.Connection = conn;
                            INSERTAppt.CommandType = CommandType.Text;
                            INSERTAppt.ExecuteNonQuery();
                        }
                        else if (ToothNOEimg72.ToString() == word)
                        {
                            OracleCommand INSERTAppt = new OracleCommand("INSERT INTO TREATMENT_PLAN_DETAILS (TP_SEQ,TOOTHNO,TREATMENT_ID,QTY,PRICE,STATUS,PF_SEQ,DATEOFPLANTREADMENT,ISOFFER,LAB_PRICE,DOC_PRICE) VALUES ('"
                           + appID + "','"
                           + ToothNOEimg72 + "' ,'"
                           + treatmentID + "','"
                           + qty + "','"
                           + price + "','"
                           + HttpContext.Current.Session["UserId"].ToString()
                           + "','"
                           + PatientID
                           + "',to_date('" + DateTime.Now.ToString("dd/MM/yyyy")
                           + "','DD/MM/YYYY'),'0','" + LabID + "','" + DocPrice + "' )");
                            INSERTAppt.Connection = conn;
                            INSERTAppt.CommandType = CommandType.Text;
                            INSERTAppt.ExecuteNonQuery();
                        }
                        else if (ToothNOEimg73.ToString() == word)
                        {
                            OracleCommand INSERTAppt = new OracleCommand("INSERT INTO TREATMENT_PLAN_DETAILS (TP_SEQ,TOOTHNO,TREATMENT_ID,QTY,PRICE,STATUS,PF_SEQ,DATEOFPLANTREADMENT,ISOFFER,LAB_PRICE,DOC_PRICE) VALUES ('"
                           + appID + "','"
                           + ToothNOEimg73 + "' ,'"
                           + treatmentID + "','"
                           + qty + "','"
                           + price + "','"
                           + HttpContext.Current.Session["UserId"].ToString()
                           + "','"
                           + PatientID
                           + "',to_date('" + DateTime.Now.ToString("dd/MM/yyyy")
                           + "','DD/MM/YYYY'),'0','" + LabID + "','" + DocPrice + "' )");
                            INSERTAppt.Connection = conn;
                            INSERTAppt.CommandType = CommandType.Text;
                            INSERTAppt.ExecuteNonQuery();
                        }
                        else if (ToothNOEimg74.ToString() == word)
                        {
                            OracleCommand INSERTAppt = new OracleCommand("INSERT INTO TREATMENT_PLAN_DETAILS (TP_SEQ,TOOTHNO,TREATMENT_ID,QTY,PRICE,STATUS,PF_SEQ,DATEOFPLANTREADMENT,ISOFFER,LAB_PRICE,DOC_PRICE) VALUES ('"
                           + appID + "','"
                           + ToothNOEimg74 + "' ,'"
                           + treatmentID + "','"
                           + qty + "','"
                           + price + "','"
                           + HttpContext.Current.Session["UserId"].ToString()
                           + "','"
                           + PatientID
                           + "',to_date('" + DateTime.Now.ToString("dd/MM/yyyy")
                           + "','DD/MM/YYYY'),'0','" + LabID + "','" + DocPrice + "' )");
                            INSERTAppt.Connection = conn;
                            INSERTAppt.CommandType = CommandType.Text;
                            INSERTAppt.ExecuteNonQuery();
                        }
                        else if (ToothNOEimg75.ToString() == word)
                        {
                            OracleCommand INSERTAppt = new OracleCommand("INSERT INTO TREATMENT_PLAN_DETAILS (TP_SEQ,TOOTHNO,TREATMENT_ID,QTY,PRICE,STATUS,PF_SEQ,DATEOFPLANTREADMENT,ISOFFER,LAB_PRICE,DOC_PRICE) VALUES ('"
                           + appID + "','"
                           + ToothNOEimg75 + "' ,'"
                           + treatmentID + "','"
                           + qty + "','"
                           + price + "','"
                           + HttpContext.Current.Session["UserId"].ToString()
                           + "','"
                           + PatientID
                           + "',to_date('" + DateTime.Now.ToString("dd/MM/yyyy")
                           + "','DD/MM/YYYY'),'0','" + LabID + "','" + DocPrice + "' )");
                            INSERTAppt.Connection = conn;
                            INSERTAppt.CommandType = CommandType.Text;
                            INSERTAppt.ExecuteNonQuery();
                        }
                        else if (ToothNOEimg48.ToString() == word)
                        {
                            OracleCommand INSERTAppt = new OracleCommand("INSERT INTO TREATMENT_PLAN_DETAILS (TP_SEQ,TOOTHNO,TREATMENT_ID,QTY,PRICE,STATUS,PF_SEQ,DATEOFPLANTREADMENT,ISOFFER,LAB_PRICE,DOC_PRICE) VALUES ('"
                           + appID + "','"
                           + ToothNOEimg48 + "' ,'"
                           + treatmentID + "','"
                           + qty + "','"
                           + price + "','"
                           + HttpContext.Current.Session["UserId"].ToString()
                           + "','"
                           + PatientID
                           + "',to_date('" + DateTime.Now.ToString("dd/MM/yyyy")
                           + "','DD/MM/YYYY'),'0','" + LabID + "','" + DocPrice + "' )");
                            INSERTAppt.Connection = conn;
                            INSERTAppt.CommandType = CommandType.Text;
                            INSERTAppt.ExecuteNonQuery();
                        }
                        else if (ToothNOEimg47.ToString() == word)
                        {
                            OracleCommand INSERTAppt = new OracleCommand("INSERT INTO TREATMENT_PLAN_DETAILS (TP_SEQ,TOOTHNO,TREATMENT_ID,QTY,PRICE,STATUS,PF_SEQ,DATEOFPLANTREADMENT,ISOFFER,LAB_PRICE,DOC_PRICE) VALUES ('"
                           + appID + "','"
                           + ToothNOEimg47 + "' ,'"
                           + treatmentID + "','"
                           + qty + "','"
                           + price + "','"
                           + HttpContext.Current.Session["UserId"].ToString()
                           + "','"
                           + PatientID
                           + "',to_date('" + DateTime.Now.ToString("dd/MM/yyyy")
                           + "','DD/MM/YYYY'),'0','" + LabID + "','" + DocPrice + "' )");
                            INSERTAppt.Connection = conn;
                            INSERTAppt.CommandType = CommandType.Text;
                            INSERTAppt.ExecuteNonQuery();
                        }
                        else if (ToothNOEimg46.ToString() == word)
                        {
                            OracleCommand INSERTAppt = new OracleCommand("INSERT INTO TREATMENT_PLAN_DETAILS (TP_SEQ,TOOTHNO,TREATMENT_ID,QTY,PRICE,STATUS,PF_SEQ,DATEOFPLANTREADMENT,ISOFFER,LAB_PRICE,DOC_PRICE) VALUES ('"
                           + appID + "','"
                           + ToothNOEimg46 + "' ,'"
                           + treatmentID + "','"
                           + qty + "','"
                           + price + "','"
                           + HttpContext.Current.Session["UserId"].ToString()
                           + "','"
                           + PatientID
                           + "',to_date('" + DateTime.Now.ToString("dd/MM/yyyy")
                           + "','DD/MM/YYYY'),'0','" + LabID + "','" + DocPrice + "' )");
                            INSERTAppt.Connection = conn;
                            INSERTAppt.CommandType = CommandType.Text;
                            INSERTAppt.ExecuteNonQuery();
                        }
                        else if (ToothNOEimg45.ToString() == word)
                        {
                            OracleCommand INSERTAppt = new OracleCommand("INSERT INTO TREATMENT_PLAN_DETAILS (TP_SEQ,TOOTHNO,TREATMENT_ID,QTY,PRICE,STATUS,PF_SEQ,DATEOFPLANTREADMENT,ISOFFER,LAB_PRICE,DOC_PRICE) VALUES ('"
                           + appID + "','"
                           + ToothNOEimg45 + "' ,'"
                           + treatmentID + "','"
                           + qty + "','"
                           + price + "','"
                           + HttpContext.Current.Session["UserId"].ToString()
                           + "','"
                           + PatientID
                           + "',to_date('" + DateTime.Now.ToString("dd/MM/yyyy")
                           + "','DD/MM/YYYY'),'0','" + LabID + "','" + DocPrice + "' )");
                            INSERTAppt.Connection = conn;
                            INSERTAppt.CommandType = CommandType.Text;
                            INSERTAppt.ExecuteNonQuery();
                        }
                        else if (ToothNOEimg44.ToString() == word)
                        {
                            OracleCommand INSERTAppt = new OracleCommand("INSERT INTO TREATMENT_PLAN_DETAILS (TP_SEQ,TOOTHNO,TREATMENT_ID,QTY,PRICE,STATUS,PF_SEQ,DATEOFPLANTREADMENT,ISOFFER,LAB_PRICE,DOC_PRICE) VALUES ('"
                           + appID + "','"
                           + ToothNOEimg44 + "' ,'"
                           + treatmentID + "','"
                           + qty + "','"
                           + price + "','"
                           + HttpContext.Current.Session["UserId"].ToString()
                           + "','"
                           + PatientID
                           + "',to_date('" + DateTime.Now.ToString("dd/MM/yyyy")
                           + "','DD/MM/YYYY'),'0','" + LabID + "','" + DocPrice + "' )");
                            INSERTAppt.Connection = conn;
                            INSERTAppt.CommandType = CommandType.Text;
                            INSERTAppt.ExecuteNonQuery();
                        }
                        else if (ToothNOEimg43.ToString() == word)
                        {
                            OracleCommand INSERTAppt = new OracleCommand("INSERT INTO TREATMENT_PLAN_DETAILS (TP_SEQ,TOOTHNO,TREATMENT_ID,QTY,PRICE,STATUS,PF_SEQ,DATEOFPLANTREADMENT,ISOFFER,LAB_PRICE,DOC_PRICE) VALUES ('"
                           + appID + "','"
                           + ToothNOEimg43 + "' ,'"
                           + treatmentID + "','"
                           + qty + "','"
                           + price + "','"
                           + HttpContext.Current.Session["UserId"].ToString()
                           + "','"
                           + PatientID
                           + "',to_date('" + DateTime.Now.ToString("dd/MM/yyyy")
                           + "','DD/MM/YYYY'),'0','" + LabID + "','" + DocPrice + "' )");
                            INSERTAppt.Connection = conn;
                            INSERTAppt.CommandType = CommandType.Text;
                            INSERTAppt.ExecuteNonQuery();
                        }
                        else if (ToothNOEimg42.ToString() == word)
                        {
                            OracleCommand INSERTAppt = new OracleCommand("INSERT INTO TREATMENT_PLAN_DETAILS (TP_SEQ,TOOTHNO,TREATMENT_ID,QTY,PRICE,STATUS,PF_SEQ,DATEOFPLANTREADMENT,ISOFFER,LAB_PRICE,DOC_PRICE) VALUES ('"
                           + appID + "','"
                           + ToothNOEimg42 + "' ,'"
                           + treatmentID + "','"
                           + qty + "','"
                           + price + "','"
                           + HttpContext.Current.Session["UserId"].ToString()
                           + "','"
                           + PatientID
                           + "',to_date('" + DateTime.Now.ToString("dd/MM/yyyy")
                           + "','DD/MM/YYYY'),'0','" + LabID + "','" + DocPrice + "' )");
                            INSERTAppt.Connection = conn;
                            INSERTAppt.CommandType = CommandType.Text;
                            INSERTAppt.ExecuteNonQuery();
                        }
                        else if (ToothNOEimg41.ToString() == word)
                        {
                            OracleCommand INSERTAppt = new OracleCommand("INSERT INTO TREATMENT_PLAN_DETAILS (TP_SEQ,TOOTHNO,TREATMENT_ID,QTY,PRICE,STATUS,PF_SEQ,DATEOFPLANTREADMENT,ISOFFER,LAB_PRICE,DOC_PRICE) VALUES ('"
                           + appID + "','"
                           + ToothNOEimg41 + "' ,'"
                           + treatmentID + "','"
                           + qty + "','"
                           + price + "','"
                           + HttpContext.Current.Session["UserId"].ToString()
                           + "','"
                           + PatientID
                           + "',to_date('" + DateTime.Now.ToString("dd/MM/yyyy")
                           + "','DD/MM/YYYY'),'0','" + LabID + "','" + DocPrice + "' )");
                            INSERTAppt.Connection = conn;
                            INSERTAppt.CommandType = CommandType.Text;
                            INSERTAppt.ExecuteNonQuery();
                        }
                        else if (ToothNOEimg31.ToString() == word)
                        {
                            OracleCommand INSERTAppt = new OracleCommand("INSERT INTO TREATMENT_PLAN_DETAILS (TP_SEQ,TOOTHNO,TREATMENT_ID,QTY,PRICE,STATUS,PF_SEQ,DATEOFPLANTREADMENT,ISOFFER,LAB_PRICE,DOC_PRICE) VALUES ('"
                           + appID + "','"
                           + ToothNOEimg31 + "' ,'"
                           + treatmentID + "','"
                           + qty + "','"
                           + price + "','"
                           + HttpContext.Current.Session["UserId"].ToString()
                           + "','"
                           + PatientID
                           + "',to_date('" + DateTime.Now.ToString("dd/MM/yyyy")
                           + "','DD/MM/YYYY'),'0','" + LabID + "','" + DocPrice + "' )");
                            INSERTAppt.Connection = conn;
                            INSERTAppt.CommandType = CommandType.Text;
                            INSERTAppt.ExecuteNonQuery();
                        }
                        else if (ToothNOEimg32.ToString() == word)
                        {
                            OracleCommand INSERTAppt = new OracleCommand("INSERT INTO TREATMENT_PLAN_DETAILS (TP_SEQ,TOOTHNO,TREATMENT_ID,QTY,PRICE,STATUS,PF_SEQ,DATEOFPLANTREADMENT,ISOFFER,LAB_PRICE,DOC_PRICE) VALUES ('"
                           + appID + "','"
                           + ToothNOEimg32 + "' ,'"
                           + treatmentID + "','"
                           + qty + "','"
                           + price + "','"
                           + HttpContext.Current.Session["UserId"].ToString()
                           + "','"
                           + PatientID
                           + "',to_date('" + DateTime.Now.ToString("dd/MM/yyyy")
                           + "','DD/MM/YYYY'),'0','" + LabID + "','" + DocPrice + "' )");
                            INSERTAppt.Connection = conn;
                            INSERTAppt.CommandType = CommandType.Text;
                            INSERTAppt.ExecuteNonQuery();
                        }
                        else if (ToothNOEimg33.ToString() == word)
                        {
                            OracleCommand INSERTAppt = new OracleCommand("INSERT INTO TREATMENT_PLAN_DETAILS (TP_SEQ,TOOTHNO,TREATMENT_ID,QTY,PRICE,STATUS,PF_SEQ,DATEOFPLANTREADMENT,ISOFFER,LAB_PRICE,DOC_PRICE) VALUES ('"
                           + appID + "','"
                           + ToothNOEimg33 + "' ,'"
                           + treatmentID + "','"
                           + qty + "','"
                           + price + "','"
                           + HttpContext.Current.Session["UserId"].ToString()
                           + "','"
                           + PatientID
                           + "',to_date('" + DateTime.Now.ToString("dd/MM/yyyy")
                           + "','DD/MM/YYYY'),'0','" + LabID + "','" + DocPrice + "' )");
                            INSERTAppt.Connection = conn;
                            INSERTAppt.CommandType = CommandType.Text;
                            INSERTAppt.ExecuteNonQuery();
                        }
                        else if (ToothNOEimg34.ToString() == word)
                        {
                            OracleCommand INSERTAppt = new OracleCommand("INSERT INTO TREATMENT_PLAN_DETAILS (TP_SEQ,TOOTHNO,TREATMENT_ID,QTY,PRICE,STATUS,PF_SEQ,DATEOFPLANTREADMENT,ISOFFER,LAB_PRICE,DOC_PRICE) VALUES ('"
                           + appID + "','"
                           + ToothNOEimg34 + "' ,'"
                           + treatmentID + "','"
                           + qty + "','"
                           + price + "','"
                           + HttpContext.Current.Session["UserId"].ToString()
                           + "','"
                           + PatientID
                           + "',to_date('" + DateTime.Now.ToString("dd/MM/yyyy")
                           + "','DD/MM/YYYY'),'0','" + LabID + "','" + DocPrice + "' )");
                            INSERTAppt.Connection = conn;
                            INSERTAppt.CommandType = CommandType.Text;
                            INSERTAppt.ExecuteNonQuery();
                        }
                        else if (ToothNOEimg35.ToString() == word)
                        {
                            OracleCommand INSERTAppt = new OracleCommand("INSERT INTO TREATMENT_PLAN_DETAILS (TP_SEQ,TOOTHNO,TREATMENT_ID,QTY,PRICE,STATUS,PF_SEQ,DATEOFPLANTREADMENT,ISOFFER,LAB_PRICE,DOC_PRICE) VALUES ('"
                           + appID + "','"
                           + ToothNOEimg35 + "' ,'"
                           + treatmentID + "','"
                           + qty + "','"
                           + price + "','"
                           + HttpContext.Current.Session["UserId"].ToString()
                           + "','"
                           + PatientID
                           + "',to_date('" + DateTime.Now.ToString("dd/MM/yyyy")
                           + "','DD/MM/YYYY'),'0','" + LabID + "','" + DocPrice + "' )");
                            INSERTAppt.Connection = conn;
                            INSERTAppt.CommandType = CommandType.Text;
                            INSERTAppt.ExecuteNonQuery();
                        }
                        else if (ToothNOEimg36.ToString() == word)
                        {
                            OracleCommand INSERTAppt = new OracleCommand("INSERT INTO TREATMENT_PLAN_DETAILS (TP_SEQ,TOOTHNO,TREATMENT_ID,QTY,PRICE,STATUS,PF_SEQ,DATEOFPLANTREADMENT,ISOFFER,LAB_PRICE,DOC_PRICE) VALUES ('"
                           + appID + "','"
                           + ToothNOEimg36 + "' ,'"
                           + treatmentID + "','"
                           + qty + "','"
                           + price + "','"
                           + HttpContext.Current.Session["UserId"].ToString()
                           + "','"
                           + PatientID
                           + "',to_date('" + DateTime.Now.ToString("dd/MM/yyyy")
                           + "','DD/MM/YYYY'),'0','" + LabID + "','" + DocPrice + "' )");
                            INSERTAppt.Connection = conn;
                            INSERTAppt.CommandType = CommandType.Text;
                            INSERTAppt.ExecuteNonQuery();
                        }
                        else if (ToothNOEimg37.ToString() == word)
                        {
                            OracleCommand INSERTAppt = new OracleCommand("INSERT INTO TREATMENT_PLAN_DETAILS (TP_SEQ,TOOTHNO,TREATMENT_ID,QTY,PRICE,STATUS,PF_SEQ,DATEOFPLANTREADMENT,ISOFFER,LAB_PRICE,DOC_PRICE) VALUES ('"
                           + appID + "','"
                           + ToothNOEimg37 + "' ,'"
                           + treatmentID + "','"
                           + qty + "','"
                           + price + "','"
                           + HttpContext.Current.Session["UserId"].ToString()
                           + "','"
                           + PatientID
                           + "',to_date('" + DateTime.Now.ToString("dd/MM/yyyy")
                           + "','DD/MM/YYYY'),'0','" + LabID + "','" + DocPrice + "' )");
                            INSERTAppt.Connection = conn;
                            INSERTAppt.CommandType = CommandType.Text;
                            INSERTAppt.ExecuteNonQuery();
                        }
                        else if (ToothNOEimg38.ToString() == word)
                        {
                            OracleCommand INSERTAppt = new OracleCommand("INSERT INTO TREATMENT_PLAN_DETAILS (TP_SEQ,TOOTHNO,TREATMENT_ID,QTY,PRICE,STATUS,PF_SEQ,DATEOFPLANTREADMENT,ISOFFER,LAB_PRICE,DOC_PRICE) VALUES ('"
                           + appID + "','"
                           + ToothNOEimg38 + "' ,'"
                           + treatmentID + "','"
                           + qty + "','"
                           + price + "','"
                           + HttpContext.Current.Session["UserId"].ToString()
                           + "','"
                           + PatientID
                           + "',to_date('" + DateTime.Now.ToString("dd/MM/yyyy")
                           + "','DD/MM/YYYY'),'0','" + LabID + "','" + DocPrice + "' )");
                            INSERTAppt.Connection = conn;
                            INSERTAppt.CommandType = CommandType.Text;
                            INSERTAppt.ExecuteNonQuery();
                        }


                    }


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



        [WebMethod(true)]
        public static void AddTreatmentForPlan(int appID, int treatmentID, int qty, decimal price, string ToothNO)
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

                OracleCommand INSERTAppt = new OracleCommand("INSERT INTO APPOINTMENT_TREAT (APPT_SEQ,TREATMEANT_ID,TREATMENT_AMOUNT,PRICE,COST,DOC_ID,TREAT_DATE,IS_INSURANCE,PRICE_AFTER_DISCOUNT) VALUES ('" + appID + "','" + treatmentID + "','" + qty + "','" + price + "','" + Cost + "','" + ds.Tables[0].Rows[0]["EMP_ID"].ToString() + "',to_date('" + DateTime.Now.ToString("dd/MM/yyyy") + "','DD/MM/YYYY'),'N','" + price + "' )");
                INSERTAppt.Connection = conn;
                INSERTAppt.CommandType = CommandType.Text;
                INSERTAppt.ExecuteNonQuery();


                OracleCommand UpdateBranch = new OracleCommand("UPDATE TREATMENT_PLAN_DETAILS SET ISOFFER = '1'   WHERE TP_SEQ = '" + appID + "' AND TREATMENT_ID = '" + treatmentID + "'   ", conn);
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
                v.ID = dr["TP_SEQ"].ToString();
                v.EMP_NAME = dr["EMP_NAME"].ToString();
                v.NOTE = dr["NOTE"].ToString();
                v.CREATED_DATE = Convert.ToDateTime(dr["CREATED_DATE"]).ToString("dd/MM/yyyy");
                v.SIGNATUREPHOTO = dr["SIGNATUREPHOTO"].ToString();
                vp.Add(v);
            }



            return vp;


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
                OracleCommand UpdateBranch = new OracleCommand("DELETE FROM TREATMENT_PLAN_DETAILS  WHERE TP_SEQ = '" + appID + "' AND TREATMENT_ID = '" + treatmentID + "' ", conn);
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
        public static void DeleteNote(int ID)
        {

            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            try
            {
                conn.Open();
                DateTime myDateTime = DateTime.Now;
                OracleCommand UpdateBranch = new OracleCommand("DELETE FROM TREATMENT_PLAN  WHERE TP_SEQ = '" + ID + "' ", conn);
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
        public static void SendTNote(string appID, int FileNo, string notes)
        {

            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            try
            {
                conn.Open();

                //DateTime myDateTime = DateTime.Now;
                //OracleCommand UpdateBranch = new OracleCommand("UPDATE TREATMENT_PLAN SET NOTE='" + notes + "'  WHERE TP_SEQ = '" + appID + "' AND NOTE IS NULL  ", conn);
                //UpdateBranch.Connection = conn;
                //UpdateBranch.CommandType = CommandType.Text;
                //UpdateBranch.ExecuteNonQuery();

                OracleCommand INSERTAppts = new OracleCommand("INSERT INTO TREATMENT_PLAN (TP_SEQ,PF_SEQ,CREATED_BY,CREATED_DATE,NOTE) VALUES ('" + appID + "','" + FileNo + "','" + HttpContext.Current.Session["UserId"].ToString() + "',to_date('" + DateTime.Now.ToString("dd/MM/yyyy") + "','DD/MM/YYYY'),'" + notes + "' )");
                INSERTAppts.Connection = conn;
                INSERTAppts.CommandType = CommandType.Text;
                INSERTAppts.ExecuteNonQuery();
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
        public static void SendTDiagnosis(string appID, int FileNo, string Diagnosis)
        {

            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            try
            {
                conn.Open();
                OracleCommand INSERTAppts = new OracleCommand("INSERT INTO TREATMENT_PLAN_SRENDERED (TP_SEQ,PF_SEQ,DOCTORS,DATE_SR,DIAGNOSIS) VALUES ('" + appID + "','" + FileNo + "','" + HttpContext.Current.Session["NAME_Emp"].ToString() + "',to_date('" + DateTime.Now.ToString("dd/MM/yyyy") + "','DD/MM/YYYY'),'" + Diagnosis + "' )");
                INSERTAppts.Connection = conn;
                INSERTAppts.CommandType = CommandType.Text;
                INSERTAppts.ExecuteNonQuery();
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


        protected void SaveSignature_Click(object sender, EventArgs e)
        {

            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            try
            {
                conn.Open();

                string signature = signature64.Text;
                string concat = signature.Replace("data:image/png;base64,", "");
                byte[] imageBytes = Convert.FromBase64String(concat);

                MemoryStream ms = new MemoryStream(imageBytes, 0, imageBytes.Length);
                // Convert byte[] to Image
                ms.Write(imageBytes, 0, imageBytes.Length);
                System.Drawing.Image image = System.Drawing.Image.FromStream(ms, true);
                //save image
                image.Save(Server.MapPath("../signatureT_Plan/" + HidPatientID.Value + ".png"));
                //image.Save(@"E:\backupsignaturePhotos\" + txtcivilid.Text + ".png"); //if you saving jpg file

                DateTime myDateTime = DateTime.Now;
                OracleCommand UpdateBranch = new OracleCommand("UPDATE TREATMENT_PLAN SET SIGNATUREPHOTO='" + HidPatientID.Value + ".png" + "'  WHERE PF_SEQ = '" + HidPatientID.Value + "'  ", conn);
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