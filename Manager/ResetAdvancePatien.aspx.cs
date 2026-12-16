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

namespace NEWDMS.Manager
{
    public partial class ResetAdvancePatien : System.Web.UI.Page
    {
        public class Funsearchtxts
        {
            public string id { get; set; }
            public string fileNo { get; set; }
            public string name_en { get; set; }
            public string Mobile { get; set; }
            public string CIVILID { get; set; }

        }

        public class FunAdvancebypatient
        {

            public string ACCOUNT_BALANCE { get; set; }
            public string PAA_SEQ { get; set; }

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
                v.Mobile = dr["PATIENT_MOBILE"].ToString();
                v.CIVILID = dr["CIVIL_ID"].ToString();
                vp.Add(v);

            }

            return vp;


        }




        [WebMethod(true)]
        public static dynamic Advancebypatient(int fileNo)
        {


            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_Advancebypatient"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("P_PATIENT_ID", OracleDbType.Int32).Value = fileNo;
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);

            List<FunAdvancebypatient> vp = new List<FunAdvancebypatient>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                FunAdvancebypatient v = new FunAdvancebypatient();
                v.ACCOUNT_BALANCE = dr["ACCOUNT_BALANCE"].ToString();
                v.PAA_SEQ = dr["PAA_SEQ"].ToString();
                vp.Add(v);

            }

            return vp;


        }



        [WebMethod(true)]
        public static void SaveInsert(int PAA_SEQ, int PF_SEQ, decimal BALANCE_BEFORE, decimal BALANCE_AFTER, string TRX_DATE)
        {
            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            decimal resetAmount = BALANCE_AFTER;

            using (OracleConnection conn = new OracleConnection(connectionStringSettings.ConnectionString))
            {
                conn.Open();
                OracleTransaction transaction = conn.BeginTransaction();

                try
                {
                    // Do not trust BALANCE_BEFORE sent by the browser. It may have
                    // changed after the patient was loaded on the Reset screen.
                    decimal currentBalance;
                    using (OracleCommand getBalance = new OracleCommand(
                        "SELECT ACCOUNT_BALANCE " +
                        "FROM PATIENT_ADVANCE_ACCOUNT " +
                        "WHERE PAA_SEQ = :PAA_SEQ AND PF_SEQ = :PF_SEQ " +
                        "FOR UPDATE", conn))
                    {
                        getBalance.Transaction = transaction;
                        getBalance.BindByName = true;
                        getBalance.Parameters.Add("PAA_SEQ", OracleDbType.Int32).Value = PAA_SEQ;
                        getBalance.Parameters.Add("PF_SEQ", OracleDbType.Int32).Value = PF_SEQ;

                        object balanceValue = getBalance.ExecuteScalar();
                        if (balanceValue == null || balanceValue == DBNull.Value)
                            throw new InvalidOperationException("Advance account was not found.");

                        currentBalance = Convert.ToDecimal(balanceValue);
                    }

                    decimal newBalance = currentBalance - resetAmount;

                    using (OracleCommand insertTransaction = new OracleCommand(
                        "INSERT INTO ACCOUNT_INFO " +
                        "(PAA_SEQ, ACT_STATUS, PF_SEQ, TRX_TYPE, BALANCE_BEFORE, BALANCE_AFTER, TRX_BY, TRX_DATE) " +
                        "VALUES (:PAA_SEQ, 'C', :PF_SEQ, 'RESET', :BALANCE_BEFORE, :BALANCE_AFTER, :TRX_BY, SYSDATE)", conn))
                    {
                        insertTransaction.Transaction = transaction;
                        insertTransaction.BindByName = true;
                        insertTransaction.Parameters.Add("PAA_SEQ", OracleDbType.Int32).Value = PAA_SEQ;
                        insertTransaction.Parameters.Add("PF_SEQ", OracleDbType.Int32).Value = PF_SEQ;
                        insertTransaction.Parameters.Add("BALANCE_BEFORE", OracleDbType.Decimal).Value = currentBalance;
                        insertTransaction.Parameters.Add("BALANCE_AFTER", OracleDbType.Decimal).Value = newBalance;
                        insertTransaction.Parameters.Add("TRX_BY", OracleDbType.Varchar2).Value =
                            Convert.ToString(HttpContext.Current.Session["Uname"]);
                        insertTransaction.ExecuteNonQuery();
                    }

                    using (OracleCommand updateAccount = new OracleCommand(
                        "UPDATE PATIENT_ADVANCE_ACCOUNT " +
                        "SET ACCOUNT_BALANCE = :ACCOUNT_BALANCE, ACCOUNT_UPDATED_BY = :ACCOUNT_UPDATED_BY " +
                        "WHERE PAA_SEQ = :PAA_SEQ AND PF_SEQ = :PF_SEQ", conn))
                    {
                        updateAccount.Transaction = transaction;
                        updateAccount.BindByName = true;
                        updateAccount.Parameters.Add("ACCOUNT_BALANCE", OracleDbType.Decimal).Value = newBalance;
                        updateAccount.Parameters.Add("ACCOUNT_UPDATED_BY", OracleDbType.Varchar2).Value =
                            Convert.ToString(HttpContext.Current.Session["NAME_Emp"]);
                        updateAccount.Parameters.Add("PAA_SEQ", OracleDbType.Int32).Value = PAA_SEQ;
                        updateAccount.Parameters.Add("PF_SEQ", OracleDbType.Int32).Value = PF_SEQ;

                        if (updateAccount.ExecuteNonQuery() != 1)
                            throw new InvalidOperationException("Advance account update failed.");
                    }

                    transaction.Commit();
                }
                catch
                {
                    transaction.Rollback();
                    throw;
                }
            }
        }


    }
}
