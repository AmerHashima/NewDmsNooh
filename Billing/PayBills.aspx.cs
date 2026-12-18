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

    public partial class PayBills : System.Web.UI.Page
    {
        public class FunGetBillAmount
        {

            public string TOTAL_PRICE { get; set; }
            public string prvAMT { get; set; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        [WebMethod(true)]
        public static dynamic GetAllPaymentTypes()
        {
            DataSet1TableAdapters.PAYMENT_TYPESTableAdapter da = new DataSet1TableAdapters.PAYMENT_TYPESTableAdapter();

            var status = da.GetPayMode().Where(a => a.NAME != "FREE").Select(b => new
            {
                ID = b.CODE,
                textvalue = b.NAME
            });
            return status;
        }


        [WebMethod(true)]
        public static void InsertPayment(int BILLNO, string payment_method, decimal paid_amount, string receipt, string txtchange, string type, int PFile, decimal Paid, string PAASEQ, decimal prvAMT, string cost)
        {

            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            try
            {
                conn.Open();

                // Paying from the advance account is allowed only when the advance
                // itself was paid (account PAID_DONE = 'Y'); otherwise the bill would be
                // paid from money that never reached the cashier. Checked before any change.
                if (payment_method == "ACT")
                {
                    long paaSeq;
                    string accountPaidDone = null;

                    if (long.TryParse(PAASEQ, out paaSeq))
                    {
                        OracleCommand CheckAccount = new OracleCommand("SELECT NVL(PAID_DONE, 'N') FROM PATIENT_ADVANCE_ACCOUNT WHERE PAA_SEQ = :PAASEQ", conn);
                        CheckAccount.BindByName = true;
                        CheckAccount.Parameters.Add("PAASEQ", OracleDbType.Int64).Value = paaSeq;
                        accountPaidDone = Convert.ToString(CheckAccount.ExecuteScalar());
                    }

                    if (string.IsNullOrEmpty(accountPaidDone))
                    {
                        throw new InvalidOperationException("لا يوجد حساب مقدم لهذا المريض، لا يمكن الدفع من الحساب");
                    }

                    if (accountPaidDone != "Y")
                    {
                        throw new InvalidOperationException("لا يمكن الدفع من الحساب: فاتورة المقدم لم تُدفع بعد");
                    }
                }

                OracleCommand DeleteBills = new OracleCommand("DELETE FROM BILL WHERE PAID_DONE = 'Y' AND PAY_DATE IS NULL ", conn);
                DeleteBills.Connection = conn;
                DeleteBills.CommandType = CommandType.Text;
                DeleteBills.ExecuteNonQuery();

                // full Pay
                if (txtchange == "0")
                {

                    var myDateTime = DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt", CultureInfo.InvariantCulture);
                    OracleCommand UpdateBranch = new OracleCommand("UPDATE BILL SET PAID_DONE='Y',PAID_DONE_BY = '" + HttpContext.Current.Session["Uname"].ToString() + "',PAY_MODE= '" + payment_method + "',KNET_RECIPT='" + receipt + "',TOTAL_PRICE='" + paid_amount + "',PAY_DATE= to_date('" + myDateTime + "', 'MM/DD/YYYY hh:mi:ss am'),TOTAL_COST='" + cost + "'  WHERE BILL_NO = '" + BILLNO + "'  ", conn);
                    UpdateBranch.Connection = conn;
                    UpdateBranch.CommandType = CommandType.Text;
                    UpdateBranch.ExecuteNonQuery();


                    //  DataSet ds = new DataSet();
                    DataTable ds = new DataTable();
                    OracleCommand cmd = new OracleCommand();
                    OracleDataAdapter adap = new OracleDataAdapter(cmd);
                    cmd.Connection = conn; //database connection
                    cmd.CommandText = "SP_CheckACCOUNT_INFO"; //  Stored procedure name
                    cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
                    cmd.Parameters.Add("P_BILLNO", OracleDbType.Int32).Value = BILLNO;
                    cmd.Parameters.Add("CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
                    adap.Fill(ds);

                    if (payment_method == "ACT")
                    {

                        OracleCommand UpdatePAA_SEQ = new OracleCommand("UPDATE BILL SET PAA_SEQ_PAY='" + PAASEQ + "'  WHERE BILL_NO = '" + BILLNO + "'  ", conn);
                        UpdatePAA_SEQ.Connection = conn;
                        UpdatePAA_SEQ.CommandType = CommandType.Text;
                        UpdatePAA_SEQ.ExecuteNonQuery();

                    }

                    if (ds.Rows.Count > 0)
                    {
                        var BILLID = ds.Rows[0]["BILL_NO"].ToString().Any();

                        if (BILLID)
                        {
                            return;
                        }
                    }

                    

                }
                // Pay Part
                else
                {

                    var myDateTime = DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt", CultureInfo.InvariantCulture);
                    DataSet1TableAdapters.QueriesTableAdapter Qu = new DataSet1TableAdapters.QueriesTableAdapter();
                    var BillNo = Qu.GetMaxBillNo().ToString();

                    OracleCommand INSERTVisit = new OracleCommand("INSERT INTO BILL (BILL_NO,APPT_SEQ,PAID_DONE,BILL_DATE,BILL_TYPE,PF_SEQ,BRANCH_NO,PARTIAL_PAY,DOC_ID,TOTAL_PRICE,PARTIAL_SEQ,DISCOUNT_BILL,LAB_REQUEST_NO) SELECT '" + BillNo + "', APPT_SEQ,PAID_DONE,BILL_DATE,BILL_TYPE,PF_SEQ,BRANCH_NO,'Y',DOC_ID,'" + txtchange + "',PARTIAL_SEQ,DISCOUNT_BILL,LAB_REQUEST_NO  FROM BILL WHERE BILL_NO = '" + BILLNO + "' ");

                    INSERTVisit.Connection = conn;
                    INSERTVisit.CommandType = CommandType.Text;
                    INSERTVisit.ExecuteNonQuery();



                    OracleCommand UpdateBranch = new OracleCommand("UPDATE BILL SET PAID_DONE='Y',PAID_DONE_BY = '" + HttpContext.Current.Session["Uname"].ToString() + "',PAY_MODE= '" + payment_method + "',KNET_RECIPT='" + receipt + "',TOTAL_PRICE='" + paid_amount + "',PAY_DATE= to_date('" + myDateTime + "', 'MM/DD/YYYY hh:mi:ss am'),PARTIAL_PAY='Y',REMIND_AMT='" + txtchange + "',PRV_AMT='" + (prvAMT == 0 ? 0 : prvAMT) + "',TOTAL_COST='" + cost + "'  WHERE BILL_NO = '" + BILLNO + "'  ", conn);
                    UpdateBranch.Connection = conn;
                    UpdateBranch.CommandType = CommandType.Text;
                    UpdateBranch.ExecuteNonQuery();


                    //  DataSet ds = new DataSet();
                    DataTable ds = new DataTable();
                    OracleCommand cmd = new OracleCommand();
                    OracleDataAdapter adap = new OracleDataAdapter(cmd);
                    cmd.Connection = conn; //database connection
                    cmd.CommandText = "SP_CheckACCOUNT_INFO"; //  Stored procedure name
                    cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
                    cmd.Parameters.Add("P_BILLNO", OracleDbType.Int32).Value = BILLNO;
                    cmd.Parameters.Add("CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
                    adap.Fill(ds);

                    if (payment_method == "ACT")
                    {

                        //var colled = decimal.Parse(Balance) - Paid;

                        //OracleCommand UpdateAccount = new OracleCommand("UPDATE PATIENT_ADVANCE_ACCOUNT SET ACCOUNT_BALANCE='" + colled + "'  WHERE PF_SEQ = '" + PFile + "'  ", conn);
                        //UpdateAccount.Connection = conn;
                        //UpdateAccount.CommandType = CommandType.Text;
                        //UpdateAccount.ExecuteNonQuery();

                        OracleCommand UpdatePAA_SEQ = new OracleCommand("UPDATE BILL SET PAA_SEQ_PAY='" + PAASEQ + "'  WHERE BILL_NO = '" + BILLNO + "'  ", conn);
                        UpdatePAA_SEQ.Connection = conn;
                        UpdatePAA_SEQ.CommandType = CommandType.Text;
                        UpdatePAA_SEQ.ExecuteNonQuery();
                    }

                    if (ds.Rows.Count > 0)
                    {
                        var BILLID = ds.Rows[0]["BILL_NO"].ToString().Any();

                        if (BILLID)
                        {
                            return;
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
        public static dynamic GetBillAmount(int BILLNO)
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
            cmd.Parameters.Add("A_BILLNO ", OracleDbType.Int32).Value = BILLNO;
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);

            List<FunGetBillAmount> vp = new List<FunGetBillAmount>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                FunGetBillAmount v = new FunGetBillAmount();
                v.TOTAL_PRICE = dr["TOTAL_PRICE"].ToString();
                v.prvAMT = dr["prvAMT"].ToString() == "" ? "0" : dr["prvAMT"].ToString();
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
                v.PAID_DONE = dr["PAID_DONE"].ToString();
                v.PAA_SEQ = dr["PAA_SEQ"].ToString();
                vp.Add(v);
            }
            return vp;


        }





    }
}