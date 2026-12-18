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

namespace NEWDMS.Accounting
{
    public partial class Bill_control : System.Web.UI.Page
    {
        public class FunBillCon
        {
            public string APPT_SEQ { get; set; }
            public string BILL_DATE { get; set; }
            public string PAY_DATE { get; set; }
            public string TOTAL_PRICE { get; set; }
            public string DISCOUNT_BILL { get; set; }
            public string BILL_TYPE { get; set; }
            public string PAID_DONE_BY { get; set; }
            public string PAY_MODE { get; set; }
            public string BRANCH_NO { get; set; }
            public string KNET_RECIPT { get; set; }
            public string IP_SEQ { get; set; }
            public string PF_SEQ { get; set; }
            public string rechNo { get; set; }
            public string PARTIAL_PAY { get; set; }
            public string LAB_REQUEST_NO { get; set; }

        }
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        [WebMethod(true)]
        public static dynamic GetAllPaymentTypes()
        {
            DataSet1TableAdapters.PAYMENT_TYPESTableAdapter da = new DataSet1TableAdapters.PAYMENT_TYPESTableAdapter();

            var status = da.GetPayMode().Where(a=> a.ID != 5).Select(b => new
            {
                ID = b.CODE,
                textvalue = b.NAME
            });
            return status;
        }

        [WebMethod(true)]
        public static dynamic GetBranch()
        {
            DataSet1TableAdapters.BRANCHESTableAdapter da = new DataSet1TableAdapters.BRANCHESTableAdapter();

            var BRANCH_NAMEById = da.GetAllBranche().Where(a => a.REAL_BRANCH == "Y").OrderBy(a => a.BRANCH_NO).Select(p => new
            {
                ID = p.BRANCH_NO,
                BRANCHNAME = p.BRANCH_NAME,

            });
            return BRANCH_NAMEById;
        }


        [WebMethod(true)]
        public static dynamic GetAllInsCompany()
        {
            DataSet1TableAdapters.INSURANCE_PROCEDURETableAdapter da = new DataSet1TableAdapters.INSURANCE_PROCEDURETableAdapter();

            var status = da.GetAllInsuranceProcedure().Where(a => a.REAL_INSURANCE == "Y").Select(b => new
            {
                ID = b.IP_SEQ,
                name_en = b.IP_COMPANY_NAME,

            });
            return status;
        }



        [WebMethod(true)]
        public static dynamic GetBillControl(int BillNo)
        {
            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;


            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_BILLCONTROL"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("P_BILLNO", OracleDbType.Int32).Value = BillNo;
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);

            List<FunBillCon> vp = new List<FunBillCon>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                FunBillCon v = new FunBillCon();
                v.APPT_SEQ = dr["APPT_SEQ"].ToString();
                v.BILL_DATE = Convert.ToDateTime(dr["BILL_DATE"]).ToString("dd/MM/yyyy hh:mm:ss tt", CultureInfo.InvariantCulture);
                v.PAY_DATE = dr["PAY_DATE"].ToString() == "" ? "" : Convert.ToDateTime(dr["PAY_DATE"]).ToString("dd/MM/yyyy hh:mm:ss tt", CultureInfo.InvariantCulture);
                v.TOTAL_PRICE = dr["TOTAL_PRICE"].ToString();
                v.DISCOUNT_BILL = dr["DISCOUNT_BILL"].ToString();
                v.BILL_TYPE = dr["BILL_TYPE"].ToString();
                v.PAID_DONE_BY = dr["PAID_DONE_BY"].ToString();
                v.PAY_MODE = dr["PAY_MODE"].ToString();
                v.BRANCH_NO = dr["BRANCH_NO"].ToString();
                v.KNET_RECIPT = dr["KNET_RECIPT"].ToString();
                v.IP_SEQ = dr["IP_SEQ"].ToString();
                v.PF_SEQ = dr["PF_SEQ"].ToString();
                v.rechNo = dr["PAAR_SEQ"].ToString();
                v.PARTIAL_PAY = dr["PARTIAL_PAY"].ToString();
                v.LAB_REQUEST_NO = dr["LAB_REQUEST_NO"].ToString();
                vp.Add(v);


            }



            return vp;


        }


        [WebMethod(true)]
        public static void SaveUpdate(int BILLNO, string BillDate, int PFSEQ, decimal BillAmount, string PayDate, string paymode, string insurance, string reciptno, string branch, string APPtSerial)
        {

            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            try
            {
                conn.Open();

                // Only touch the advance account when the pay mode actually switches
                // to or from ACT. Editing the date (or anything else) of a bill that
                // was already paid from the advance account must not deduct it again.
                string oldPaymode = string.Empty;
                decimal oldBillAmount = 0;

                OracleCommand GetOldBill = new OracleCommand("SELECT PAY_MODE, NVL(TOTAL_PRICE, 0) FROM BILL WHERE BILL_NO = :BILLNO", conn);
                GetOldBill.BindByName = true;
                GetOldBill.Parameters.Add("BILLNO", OracleDbType.Int32).Value = BILLNO;

                using (OracleDataReader reader = GetOldBill.ExecuteReader())
                {
                    if (reader.Read())
                    {
                        oldPaymode = reader.IsDBNull(0) ? string.Empty : reader.GetString(0);
                        oldBillAmount = reader.IsDBNull(1) ? 0 : Convert.ToDecimal(reader.GetValue(1));
                    }
                }

                decimal actAmountDifference = 0;

                if (oldPaymode != "ACT" && paymode == "ACT")
                {
                    actAmountDifference = BillAmount;
                }
                else if (oldPaymode == "ACT" && paymode != "ACT")
                {
                    actAmountDifference = -oldBillAmount;
                }

                if (actAmountDifference != 0)
                {
                    OracleCommand UpdateAccount = new OracleCommand("UPDATE PATIENT_ADVANCE_ACCOUNT SET ACCOUNT_CONSUMED = NVL(ACCOUNT_CONSUMED, 0) + :AMOUNT_DIFFERENCE, ACCOUNT_BALANCE = NVL(ACCOUNT_BALANCE, 0) - :AMOUNT_DIFFERENCE WHERE PF_SEQ = :PFSEQ AND (:AMOUNT_DIFFERENCE <= 0 OR NVL(ACCOUNT_BALANCE, 0) >= :AMOUNT_DIFFERENCE)", conn);
                    UpdateAccount.BindByName = true;
                    UpdateAccount.Parameters.Add("AMOUNT_DIFFERENCE", OracleDbType.Decimal).Value = actAmountDifference;
                    UpdateAccount.Parameters.Add("PFSEQ", OracleDbType.Int32).Value = PFSEQ;
                    if (UpdateAccount.ExecuteNonQuery() != 1)
                    {
                        throw new InvalidOperationException("Advance account balance is not enough.");
                    }
                }

                if (paymode == "FREE")
                {

                    var myDateTime = DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt", CultureInfo.InvariantCulture);
                    OracleCommand UpdateFree = new OracleCommand("UPDATE BILL SET PAID_DONE='Y',PAID_DONE_BY='" + HttpContext.Current.Session["Uname"].ToString() + "', BILL_DATE=to_date('" + BillDate + "', 'DD/MM/YYYY hh:mi:ss am'),BRANCH_NO='" + branch + "' , PAY_MODE= '" + paymode + "',PAY_DATE= to_date('" + myDateTime + "', 'MM/DD/YYYY hh:mi:ss am'),KNET_RECIPT='" + reciptno + "',TOTAL_PRICE=0  WHERE BILL_NO = '" + BILLNO + "'  ", conn);
                    UpdateFree.Connection = conn;
                    UpdateFree.CommandType = CommandType.Text;
                    UpdateFree.ExecuteNonQuery();
               
                }
                else
                {
                    OracleCommand UpdateBranch = new OracleCommand("UPDATE BILL SET BILL_DATE=to_date('" + BillDate + "', 'DD/MM/YYYY hh:mi:ss am'),BRANCH_NO='" + branch + "' , PAY_MODE= '" + paymode + "',KNET_RECIPT='" + reciptno + "',PAY_DATE= to_date('" + PayDate + "', 'DD/MM/YYYY hh:mi:ss am')  WHERE BILL_NO = '" + BILLNO + "'  ", conn);
                    UpdateBranch.Connection = conn;
                    UpdateBranch.CommandType = CommandType.Text;
                    UpdateBranch.ExecuteNonQuery();

                    OracleCommand UpdateAPPT = new OracleCommand("UPDATE APPOINTMENT SET  IP_SEQ = '" + insurance + "'  WHERE APPT_SEQ = '" + APPtSerial + "'  ", conn);
                    UpdateAPPT.Connection = conn;
                    UpdateAPPT.CommandType = CommandType.Text;
                    UpdateAPPT.ExecuteNonQuery();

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
        public static void SaveUnpaid(int BILLNO, string BillType, int PFSEQ, decimal BillAmount, string rechNo, string PARTIAL_PAY, int APPtSerial, string paymode, int LAB_NO)
        {

            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            try
            {
                conn.Open();

                if (BillType == "ADVANCE")
                {
                    // Block un-paying the advance bill when bills were already paid from the
                    // advance account (pay mode ACT) after the advance was paid.
                    // Runs before any change, so nothing is updated when it is blocked.
                    List<string> billsPaidFromAccount = new List<string>();

                    OracleCommand CheckActBills = new OracleCommand(
                        "SELECT b.BILL_NO FROM BILL b, BILL adv " +
                        "WHERE adv.BILL_NO = :BILLNO " +
                        "AND b.PF_SEQ = adv.PF_SEQ " +
                        "AND b.BILL_NO <> adv.BILL_NO " +
                        "AND b.PAY_MODE = 'ACT' AND b.PAID_DONE = 'Y' " +
                        "AND (adv.PAY_DATE IS NULL OR b.PAY_DATE >= adv.PAY_DATE) " +
                        "ORDER BY b.PAY_DATE, b.BILL_NO", conn);
                    CheckActBills.BindByName = true;
                    CheckActBills.Parameters.Add("BILLNO", OracleDbType.Int32).Value = BILLNO;

                    using (OracleDataReader reader = CheckActBills.ExecuteReader())
                    {
                        while (reader.Read())
                        {
                            billsPaidFromAccount.Add(Convert.ToString(reader.GetValue(0)));
                        }
                    }

                    if (billsPaidFromAccount.Count > 0)
                    {
                        throw new InvalidOperationException(
                            "ممنوع إلغاء دفع فاتورة المقدم، تم دفع فواتير من الحساب بعدها: " +
                            string.Join(", ", billsPaidFromAccount));
                    }
                   

                        OracleCommand UpdateAccount = new OracleCommand("UPDATE PATIENT_ADVANCE_ACCOUNT SET PAID_DONE='N'  WHERE PF_SEQ = '" + PFSEQ + "'  ", conn);
                        UpdateAccount.Connection = conn;
                        UpdateAccount.CommandType = CommandType.Text;
                        UpdateAccount.ExecuteNonQuery();
   

                }

                if (BillType == "RECHARGES") {

                    OracleCommand Recharge = new OracleCommand("UPDATE PATIENT_ADVANCE_ACCOUNT_RECH SET PAID_DONE='N'  WHERE PAAR_SEQ = '" + rechNo + "'  ", conn);
                    Recharge.Connection = conn;
                    Recharge.CommandType = CommandType.Text;
                    Recharge.ExecuteNonQuery();

                    // Calculate in SQL: a NULL balance is treated as 0 instead of
                    // failing in decimal.Parse("").
                    OracleCommand UpdateAccount = new OracleCommand("UPDATE PATIENT_ADVANCE_ACCOUNT SET ACCOUNT_BALANCE = NVL(ACCOUNT_BALANCE, 0) - :AMOUNT WHERE PF_SEQ = :PFSEQ", conn);
                    UpdateAccount.BindByName = true;
                    UpdateAccount.Parameters.Add("AMOUNT", OracleDbType.Decimal).Value = BillAmount;
                    UpdateAccount.Parameters.Add("PFSEQ", OracleDbType.Int32).Value = PFSEQ;
                    UpdateAccount.ExecuteNonQuery();


                }

                // Advance-account refund, calculated from the bill itself:
                // trigger UPDATE_BILL_PAY_ACTT deducts BILL.TOTAL_PRICE from account
                // BILL.PAA_SEQ_PAY when PAA_SEQ_PAY is set, so a filled PAA_SEQ_PAY means
                // "deducted and not refunded yet". Refund TOTAL_PRICE to that account and
                // clear PAA_SEQ_PAY, so the refund can happen only once and paying the bill
                // again from the account deducts again. ACCOUNT_INFO is not touched.
                // The bill row is locked and everything runs in one transaction.
                {
                    OracleTransaction refundTrx = conn.BeginTransaction();
                    try
                    {
                        long paaSeqPay = 0;
                        decimal paidAmount = 0;

                        OracleCommand GetBillAct = new OracleCommand("SELECT PAA_SEQ_PAY, NVL(TOTAL_PRICE, 0) FROM BILL WHERE BILL_NO = :BILLNO FOR UPDATE", conn);
                        GetBillAct.BindByName = true;
                        GetBillAct.Parameters.Add("BILLNO", OracleDbType.Int32).Value = BILLNO;
                        using (OracleDataReader reader = GetBillAct.ExecuteReader())
                        {
                            if (reader.Read() && !reader.IsDBNull(0))
                            {
                                paaSeqPay = Convert.ToInt64(reader.GetValue(0));
                                paidAmount = Convert.ToDecimal(reader.GetValue(1));
                            }
                        }

                        if (paaSeqPay != 0)
                        {
                            OracleCommand RefundAccount = new OracleCommand("UPDATE PATIENT_ADVANCE_ACCOUNT SET ACCOUNT_BALANCE = NVL(ACCOUNT_BALANCE, 0) + :AMOUNT, ACCOUNT_CONSUMED = NVL(ACCOUNT_CONSUMED, 0) - :AMOUNT WHERE PAA_SEQ = :PAASEQ", conn);
                            RefundAccount.BindByName = true;
                            RefundAccount.Parameters.Add("AMOUNT", OracleDbType.Decimal).Value = paidAmount;
                            RefundAccount.Parameters.Add("PAASEQ", OracleDbType.Int64).Value = paaSeqPay;
                            if (RefundAccount.ExecuteNonQuery() != 1)
                            {
                                throw new InvalidOperationException("حساب المقدم الذي تم الدفع منه غير موجود، لا يمكن إلغاء دفع الفاتورة");
                            }

                            OracleCommand ClearPaaSeqPay = new OracleCommand("UPDATE BILL SET PAA_SEQ_PAY = NULL WHERE BILL_NO = :BILLNO", conn);
                            ClearPaaSeqPay.BindByName = true;
                            ClearPaaSeqPay.Parameters.Add("BILLNO", OracleDbType.Int32).Value = BILLNO;
                            ClearPaaSeqPay.ExecuteNonQuery();
                        }

                        refundTrx.Commit();
                    }
                    catch
                    {
                        refundTrx.Rollback();
                        throw;
                    }



                }

                if (PARTIAL_PAY == "Y")
                {
                    DataSet1TableAdapters.QueriesTableAdapter Qu = new DataSet1TableAdapters.QueriesTableAdapter();


                    if (BillType == "TREATMENT")
                    {

                        var AmountUnpaidCount = Qu.getCountOfApptBill(APPtSerial).ToString();

                        if (AmountUnpaidCount == "0")
                        {
                            OracleCommand UpdateFinals = new OracleCommand("UPDATE BILL SET PAID_DONE='N',PAID_DONE_BY='',TOTAL_PRICE='" + BillAmount + "', PAY_MODE= '',KNET_RECIPT='', PAY_DATE= to_date('','DD/MM/YYYY hh:mi:ss am')  WHERE BILL_NO = '" + BILLNO + "'  ", conn);
                            UpdateFinals.Connection = conn;
                            UpdateFinals.CommandType = CommandType.Text;
                            UpdateFinals.ExecuteNonQuery();
                            return;
                        }
                        else
                        {

                            var AmountUnpaid = Qu.GetUnpaidTotalAmount(APPtSerial).ToString();
                            // var check_AmountUnpaid = AmountUnpaid == "" ? "0" : AmountUnpaid;
                            var Unpaid_colled = decimal.Parse(AmountUnpaid) + BillAmount;


                            OracleCommand UpdateBranch = new OracleCommand("UPDATE BILL SET TOTAL_PRICE='" + Unpaid_colled + "'  WHERE APPT_SEQ = '" + APPtSerial + "' AND PAID_DONE ='N'  ", conn);
                            UpdateBranch.Connection = conn;
                            UpdateBranch.CommandType = CommandType.Text;
                            UpdateBranch.ExecuteNonQuery();

                            OracleCommand DeleteBills = new OracleCommand("DELETE FROM BILL WHERE BILL_NO = '" + BILLNO + "'  ", conn);
                            DeleteBills.Connection = conn;
                            DeleteBills.CommandType = CommandType.Text;
                            DeleteBills.ExecuteNonQuery();
                        }

                    }
                    else if (BillType == "LAB")
                    {
                        var AmountUnpaidCount = Qu.getCountOfApptBill(APPtSerial).ToString();

                        if (AmountUnpaidCount == "0")
                        {
                            OracleCommand UpdateFinals = new OracleCommand("UPDATE BILL SET PAID_DONE='N',PAID_DONE_BY='',TOTAL_PRICE='" + BillAmount + "', PAY_MODE= '',KNET_RECIPT='', PAY_DATE= to_date('','DD/MM/YYYY hh:mi:ss am')  WHERE BILL_NO = '" + BILLNO + "'  ", conn);
                            UpdateFinals.Connection = conn;
                            UpdateFinals.CommandType = CommandType.Text;
                            UpdateFinals.ExecuteNonQuery();
                            return;
                        }
                        else
                        {

                            var LabAmountUnpaid = Qu.GetUnpaidTotalLabAmount(LAB_NO).ToString();
                            var Unpaid_colledLab = decimal.Parse(LabAmountUnpaid) + BillAmount;

                            OracleCommand UpdateBranch = new OracleCommand("UPDATE BILL SET TOTAL_PRICE='" + Unpaid_colledLab + "'  WHERE LAB_REQUEST_NO = '" + LAB_NO + "' AND PAID_DONE ='N'  ", conn);
                            UpdateBranch.Connection = conn;
                            UpdateBranch.CommandType = CommandType.Text;
                            UpdateBranch.ExecuteNonQuery();

                            OracleCommand DeleteBills = new OracleCommand("DELETE FROM BILL WHERE BILL_NO = '" + BILLNO + "'  ", conn);
                            DeleteBills.Connection = conn;
                            DeleteBills.CommandType = CommandType.Text;
                            DeleteBills.ExecuteNonQuery();

                        }

                    }


                }


                OracleCommand UpdateFinal = new OracleCommand("UPDATE BILL SET PAID_DONE='N',PAID_DONE_BY='',TOTAL_PRICE='', PAY_MODE= '',KNET_RECIPT='', PAY_DATE= to_date('','DD/MM/YYYY hh:mi:ss am')  WHERE BILL_NO = '" + BILLNO + "'  ", conn);
                UpdateFinal.Connection = conn;
                UpdateFinal.CommandType = CommandType.Text;
                UpdateFinal.ExecuteNonQuery();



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
        public static void SaveDelete(int BILLNO, string DeletedReason)
        {

            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            try
            {
                conn.Open();

                var myDateTime = DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt", CultureInfo.InvariantCulture);
                OracleCommand UpdateBranch = new OracleCommand("UPDATE BILL SET  DELETED_DATE= to_date('" + myDateTime + "','MM/DD/YYYY hh:mi:ss am'),DELETED_BY = '" + HttpContext.Current.Session["Uname"].ToString() + "',DELETED_REASON = '" + DeletedReason + "',DELETED_SCREEN='Bill Control'   WHERE BILL_NO = '" + BILLNO + "'  ", conn);
                UpdateBranch.Connection = conn;
                UpdateBranch.CommandType = CommandType.Text;
                UpdateBranch.ExecuteNonQuery();


                OracleCommand DeleteBills = new OracleCommand("DELETE FROM BILL WHERE BILL_NO = '" + BILLNO + "'  ", conn);
                DeleteBills.Connection = conn;
                DeleteBills.CommandType = CommandType.Text;
                DeleteBills.ExecuteNonQuery();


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
