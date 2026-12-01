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

namespace NEWDMS.Doctors
{
    public partial class AddFavTreatment : System.Web.UI.Page
    {
        public class DocFavoirtTreat
        {

            public string TREATMENTID { set; get; }
            public string TREATMENTCODE { set; get; }
            public string TREATMENT_DESCENG { set; get; }
            public string TREATMENTPRICE { set; get; }
            public string Lab { set; get; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {

        }


        [WebMethod(true)]
        public static dynamic GetFAVORITTREATMENT(string DocName)
        {
            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;


            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_FAVORITTREATMENT"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("P_DocName", OracleDbType.Varchar2).Value = DocName;
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);

            List<DocFavoirtTreat> vp = new List<DocFavoirtTreat>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                DocFavoirtTreat v = new DocFavoirtTreat();
                v.TREATMENTID = dr["TREATMENT_ID"].ToString();
                v.TREATMENTCODE = dr["TREATMENT_CODE"].ToString();
                v.TREATMENT_DESCENG = dr["TREATMENT_DESC_ENG"].ToString();
                v.TREATMENTPRICE = dr["TREATMENT_PRICE"].ToString();
                v.Lab = dr["Lab"].ToString();
                vp.Add(v);

            }

            return vp;
        }




        [WebMethod(true)]
        public static void RemoveTreatment(int treatmentID)
        {

            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            try
            {
                conn.Open();

                DateTime myDateTime = DateTime.Now;
                OracleCommand UpdateBranch = new OracleCommand("DELETE FROM DOC_FAV_TREATMENTS  WHERE TREATMENT_ID = '" + treatmentID + "' ", conn);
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