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

namespace NEWDMS.Appointment
{
    public partial class ApptDatePicker : System.Web.UI.Page
    {
        class FunAppTime
        {   
            public string app_time { get; set; }
            public string duration { get; set; }
            public string app_status { get; set; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            this.Title = "Appointment Date";

            var g_IsLoggedIn = Session["Uname"] == null ? false : true;

            if (!g_IsLoggedIn)
            {
                Response.Redirect("/Login.aspx", true);
            }

        }

        [WebMethod(true)]
        public static dynamic ApptDate(string dt, int DocID, string BrID)
        {
            
            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;
         

            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_AppointmentAppTime"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("A_dt", OracleDbType.Varchar2).Value = dt;
            cmd.Parameters.Add("A_Branch", OracleDbType.Int32).Value = BrID;
            cmd.Parameters.Add("A_DocID", OracleDbType.Int32).Value = DocID;
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);


            List<FunAppTime> vp = new List<FunAppTime>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                FunAppTime v = new FunAppTime();

                v.app_time = Convert.ToDateTime(dr["APPT_DATE"]).ToString("h:mm tt", CultureInfo.InvariantCulture);
                v.duration = dr["DURATION"].ToString();
                v.app_status = dr["AppStatusId"].ToString();

                vp.Add(v);

            }
            return vp;

          

        }
    }
}