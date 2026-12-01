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

namespace NEWDMS.Admin.Security
{
    public partial class EmpQuickSearch : System.Web.UI.Page
    {
        public class FunEmpQuickSearch
        {

            public string EMP_ID { set; get; }
            public string EMP_NAME { set; get; }
           
        }

        protected void Page_Load(object sender, EventArgs e)
        {

        }



        [WebMethod(true)]
        public static dynamic Fun_EmpQuickSearch(int Desgin)
        {

            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_GetAllEmployeesByDESIG"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("DropDESIG", OracleDbType.Varchar2).Value = Desgin;
            cmd.Parameters.Add("CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);

            List<FunEmpQuickSearch> vp = new List<FunEmpQuickSearch>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                FunEmpQuickSearch v = new FunEmpQuickSearch();
                v.EMP_ID = dr["EMP_ID"].ToString();
                v.EMP_NAME = dr["EMP_NAME"].ToString();
               
                vp.Add(v);


            }



            return vp;


        }
    }
}