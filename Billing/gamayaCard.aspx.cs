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

namespace NEWDMS.Billing
{
    public partial class gamayaCard : System.Web.UI.Page
    {
        public class Fungamayabypatient
        {
            public string CardBALANCE { get; set; }
            public string CARD_NUMBER { get; set; }
            public string CREATE_DATE { get; set; }
            public string CARD_VALUE { get; set; }
            public string FILENO_R1 { get; set; }
            public string FILENO_R2 { get; set; }
            public string FILENO_R3 { get; set; }

        }

        protected void Page_Load(object sender, EventArgs e)
        {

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
                v.CardBALANCE = dr["CARD_BALANCE"].ToString();
                v.CARD_NUMBER = dr["CARD_NUMBER"].ToString();
                v.CREATE_DATE = dr["CREATE_DATE"].ToString();
                v.CARD_VALUE = dr["CARD_VALUE"].ToString();
                v.FILENO_R1 = dr["FileOne"].ToString();
                v.FILENO_R2 = dr["FileTwo"].ToString();
                v.FILENO_R3 = dr["FILEThree"].ToString();
                vp.Add(v);

            }

            return vp;


        }



        [WebMethod(true)]
        public static void InsertgamayaCard(int FileNo, decimal CardValue, string CardNumber, int branchID, int FileNoR1, int FileNoR2, int FileNoR3)
        {
            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;


            try
            {

                conn.Open();
                DateTime myDateTime = DateTime.Now;

                string s = myDateTime.ToString("MM/dd/yyyy hh:mm:ss tt");

                DataSet1TableAdapters.QueriesTableAdapter Qu = new DataSet1TableAdapters.QueriesTableAdapter();

                OracleCommand INSERTAppt = new OracleCommand("INSERT INTO GAMAYA_CARD (PF_SEQ,CARD_VALUE,CARD_NUMBER,CREATE_DATE,CREATED_BY,BRANCH_NO,TYPE,FILENOR1,FILENOR2,FILENOR3) VALUES ('" + FileNo + "','" + CardValue + "','" + CardNumber + "',to_date('" + s + "', 'MM/DD/YYYY hh:mi:ss am'),'" + HttpContext.Current.Session["NAME_Emp"].ToString() + "','" + branchID + "','OPENA BALANCE','" + FileNoR1 + "','" + FileNoR2 + "','" + FileNoR3 + "')");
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
        public static void UpdatetgamayaCard(int FileNo, string CardNumber, int FileNoR1, int FileNoR2, int FileNoR3)
        {
            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;


            try
            {

                conn.Open();
                OracleCommand UpdatePAA_SEQ = new OracleCommand("UPDATE GAMAYA_CARD SET CARD_NUMBER ='"+ CardNumber + "', FILENOR1='" + FileNoR1 + "',FILENOR2='" + FileNoR2 + "',FILENOR3='" + FileNoR3 + "'  WHERE PF_SEQ = '" + FileNo + "' AND TYPE = 'OPENA BALANCE'  ", conn);
                UpdatePAA_SEQ.Connection = conn;
                UpdatePAA_SEQ.CommandType = CommandType.Text;
                UpdatePAA_SEQ.ExecuteNonQuery();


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