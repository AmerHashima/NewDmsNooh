using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.IO;
using System.Web;
using System.Web.Services;

namespace NEWDMS.Doctors
{
    public partial class TServiceRendered : System.Web.UI.Page
    {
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
            public string BARCODEIMG { get; set; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {

        }





        [WebMethod(true)]
        public static void FunEditServiceRendered(int ID, string SRE, string CodeNo, string InvNo, string PaidAmt, string BalanceAmt, string CashierID, string IMP)
        {
            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            try
            {

                conn.Open();
                DateTime myDateTime = DateTime.Now;
                OracleCommand UpdateBranch = new OracleCommand("UPDATE TREATMENT_PLAN_SRENDERED SET S_RENDERED = '" + SRE + "',CODE_NO = '" + CodeNo + "',INVOICE_NO = '" + InvNo + "',PAID = '" + PaidAmt + "',BALANCE='" + BalanceAmt + "',CASHIER = '" + CashierID + "',IMPLANT_TYPE='" + IMP + "'      WHERE ID = '" + ID + "'  ", conn);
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
                v.BARCODEIMG = dr["BARCODE_IMG"].ToString();
                vp.Add(v);
            }



            return vp;


        }



        [WebMethod(true)]
        public static void RemoveTreatment(int ID)
        {

            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            try
            {
                conn.Open();
                DateTime myDateTime = DateTime.Now;
                OracleCommand UpdateBranch = new OracleCommand("DELETE FROM TREATMENT_PLAN_SRENDERED  WHERE ID = '" + ID + "' ", conn);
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

        protected void btnSendTSave_Click(object sender, EventArgs e)
        {
            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;


            try
            {

                conn.Open();


                string BARCODE_strname = Path.GetFileName(Guid.NewGuid() + "_" + Barcode_img.FileName.ToString());
                string fileExtension1 = Path.GetExtension(BARCODE_strname);
                if (Barcode_img.FileName.ToString() != string.Empty)
                    Barcode_img.PostedFile.SaveAs(Server.MapPath("../DOCUMENTS/barcode/") + BARCODE_strname);


                OracleCommand INSERTAppt = new OracleCommand("INSERT INTO TREATMENT_PLAN_SRENDERED (TP_SEQ,PF_SEQ,DATE_SR,S_RENDERED,CODE_NO,INVOICE_NO,PAID,BALANCE,DOCTORS,CASHIER,IMPLANT_TYPE,BARCODE_IMG) VALUES ('" +
                    APPID.Value + "','"
                    + PatientFile.Value +
                    "',to_date('" + DateTime.Now.ToString("dd/MM/yyyy") + "','DD/MM/YYYY') ,'"
                    + SRE.Text + "','"
                    + CodeNo.Text + "','"
                    + InvNo.Text + "','"
                    + PaidAmt.Text + "','"
                    + BalanceAmt.Text + "','"
                    + DocID.Text + "' ,'"
                    + CashierID.Text + "','"
                    + IMPLANT.SelectedValue + "','" + BARCODE_strname + "')");
                INSERTAppt.Connection = conn;
                INSERTAppt.CommandType = CommandType.Text;
                INSERTAppt.ExecuteNonQuery();


                Clear();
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

        private void Clear()
        {
            SRE.Text = "";
            CodeNo.Text = "";
            InvNo.Text = "";
            PaidAmt.Text = "";
            BalanceAmt.Text = "";
            IMPLANT.SelectedValue = "";
            Barcode_img.PostedFile.FileName.ToString();
        }


    }
}
