using NEWDMS.Doctors;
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
    public partial class FinishLab : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        [WebMethod(true)]
        public static dynamic LoadLabRequest(int RequestNo)
        {
            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;


            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_FINISHLAB"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("P_REQUEST_NO", OracleDbType.Int32).Value = RequestNo;
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);

            List<FunLABREQUEST> vp = new List<FunLABREQUEST>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                FunLABREQUEST v = new FunLABREQUEST();
                v.REQUEST_NO = dr["REQUEST_NO"].ToString();
                v.DEAD_DATE = Convert.ToDateTime(dr["DEAD_DATE"]).ToString("dd/M/yyyy", CultureInfo.InvariantCulture);
                v.REQUESTSTATUS = dr["REQUESTSTATUS"].ToString();
                vp.Add(v);


            }



            return vp;


        }


        [WebMethod(true)]
        public static void SaveUpdate(int RequestNo ,string Status)
        {

            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            try
            {
                conn.Open();

               
                    OracleCommand UpdateFree = new OracleCommand("UPDATE LAB_REQUEST SET REQUEST_STATUS='"+ Status + "' WHERE REQUEST_NO = '" + RequestNo + "'  ", conn);
                    UpdateFree.Connection = conn;
                    UpdateFree.CommandType = CommandType.Text;
                    UpdateFree.ExecuteNonQuery();

              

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