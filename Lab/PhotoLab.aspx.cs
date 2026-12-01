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

namespace NEWDMS.Lab
{
    public partial class PhotoLab : System.Web.UI.Page
    {
        public class Funlabphoto
        {

            public string PHOTOONE { get; set; }
            public string PHOTOTWO { get; set; }
            public string PHOTOTHREE { get; set; }

        }


        protected void Page_Load(object sender, EventArgs e)
        {

        }


        [WebMethod(true)]
        public static dynamic Getlabphotobypatient(int fileNo)
        {

            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;


            //  DateTime date = WebHelper.DateFormat(dt);

            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_labphotobypatient"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("P_PATIENT_ID", OracleDbType.Int32).Value = fileNo;
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);

            List<Funlabphoto> vp = new List<Funlabphoto>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                Funlabphoto v = new Funlabphoto();
                v.PHOTOONE = dr["PHOTO_ONE"].ToString();
                v.PHOTOTWO = dr["PHOTO_TWO"].ToString();
                v.PHOTOTHREE = dr["PHOTO_THREE"].ToString();
                vp.Add(v);

            }

            return vp;


        }
    }
}