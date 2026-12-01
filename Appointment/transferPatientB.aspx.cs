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
    public partial class transferPatientB : System.Web.UI.Page
    {
        public class Funsearchtxts
        {
            public string id { get; set; }
            public string fileNo { get; set; }
            public string name_en { get; set; }
            public string name_ar { get; set; }
            public string mobile { get; set; }
            public string civil { get; set; }
            public string BrancName { get; set; }
            public string paid_done { get; set; }
            public string BRANCH_NO { get; set; }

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
            cmd.CommandText = "SP_TransferPatientFileNo"; //  Stored procedure name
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
                v.BrancName = dr["BrancName"].ToString();
                v.BRANCH_NO = dr["BRANCH_NO"].ToString();
                v.paid_done = dr["paid_done"].ToString() == "" ? "PAID" : "Un-Paid Bills";
                vp.Add(v);

            }

            return vp;


        }

        protected void SaveTransfet_Click(object sender, EventArgs e)
        {
            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;
            try
            {



                conn.Open();
                DataSet1TableAdapters.QueriesTableAdapter Qu = new DataSet1TableAdapters.QueriesTableAdapter();
                var TransNo = Qu.GetMaxNoTRANSFER_PATIENT().ToString();

                if (Paid.Text == "PAID")
                {
                    OracleCommand INSERTVisit = new OracleCommand("INSERT INTO TRANSFER_PATIENT (TP_SEQ,PF_SEQ,SENDER_BRANCH_NO,DESTINATION_BRANCH_NO,TRANSFER_DATE,TRANSFER_BY) VALUES ('"
                            + TransNo + "','"
                            + txtfileno.Text + "','"
                            + SenderBranchhide.Value + "','"
                            + int.Parse(HttpContext.Current.Session["UserBranch"].ToString()) + "',to_date('" + transferDate.Text + "', 'DD/MM/YYYY'),'"
                            + transferBy.Text + "')");
                    INSERTVisit.Connection = conn;
                    INSERTVisit.CommandType = CommandType.Text;
                    INSERTVisit.ExecuteNonQuery();
                    Response.Write("<script>alert('Data Successfuly'); window.close();</script>");
                }
                else {
                    Response.Write("<script>alert('You Must Paid Bills Unpaid First'); </script>");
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
    }
}