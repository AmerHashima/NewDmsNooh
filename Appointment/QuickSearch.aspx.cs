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
    public partial class QuickSearch : System.Web.UI.Page
    {
        public class Funsearchtxt
        {
            public string id { get; set; }
            public string fileNo { get; set; }
            public string name_en { get; set; }
            public string name_ar { get; set; }
            public string mobile { get; set; }
            public string civil { get; set; }


        }


        protected void Page_Load(object sender, EventArgs e)
        {
            this.Title = "Quick Search";
        }



        [WebMethod(true)]
        public static dynamic GetAllpatients(int pageNumber, int pageSize)
        {


            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;
          

      

            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_SearchPatientCode"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("PageNumber", OracleDbType.Int32).Value = pageNumber;
            cmd.Parameters.Add("PageSize", OracleDbType.Int32).Value = pageSize;
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);
            

            List<Funsearchtxt> vp = new List<Funsearchtxt>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                Funsearchtxt v = new Funsearchtxt();
                v.id = dr["PF_SEQ"].ToString();
                v.fileNo = dr["FILE_NO"].ToString();
                v.name_en = dr["NAME"].ToString();
                v.name_ar = dr["NAME_AR"].ToString();
                v.mobile = dr["PATIENT_MOBILE"].ToString();
                v.civil = dr["CIVIL_ID"].ToString();
                vp.Add(v);

            }
            return vp;
        }




        [WebMethod(true)]
        public static dynamic GetAllpatientsFillter(int fileNo)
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

            

            List<Funsearchtxt> vp = new List<Funsearchtxt>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                Funsearchtxt v = new Funsearchtxt();
                v.id = dr["PF_SEQ"].ToString();
                v.fileNo = dr["FILE_NO"].ToString();
                v.name_en = dr["NAME"].ToString();
                v.name_ar = dr["NAME_AR"].ToString();
                v.mobile = dr["PATIENT_MOBILE"].ToString();
                v.civil = dr["CIVIL_ID"].ToString();
                vp.Add(v);

            }
            return vp;
        }




        [WebMethod(true)]
        public static dynamic GetAllpatientsFillter1(string enName)
        {


            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;
          

            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_SearchPatientEnName"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("P_enName", OracleDbType.Varchar2).Value = enName;
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);



            List<Funsearchtxt> vp = new List<Funsearchtxt>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                Funsearchtxt v = new Funsearchtxt();
                v.id = dr["PF_SEQ"].ToString();
                v.fileNo = dr["FILE_NO"].ToString();
                v.name_en = dr["NAME"].ToString();
                v.name_ar = dr["NAME_AR"].ToString();
                v.mobile = dr["PATIENT_MOBILE"].ToString();
                v.civil = dr["CIVIL_ID"].ToString();
                vp.Add(v);

            }
            return vp;
        }




        [WebMethod(true)]
        public static dynamic GetAllpatientsFillter2(string arName)
        {


            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;
           

            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_SearchPatientArName"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("P_arName", OracleDbType.Varchar2).Value = arName;
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);



            List<Funsearchtxt> vp = new List<Funsearchtxt>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                Funsearchtxt v = new Funsearchtxt();
                v.id = dr["PF_SEQ"].ToString();
                v.fileNo = dr["FILE_NO"].ToString();
                v.name_en = dr["NAME"].ToString();
                v.name_ar = dr["NAME_AR"].ToString();
                v.mobile = dr["PATIENT_MOBILE"].ToString();
                v.civil = dr["CIVIL_ID"].ToString();
                vp.Add(v);

            }
            return vp;
        }




        [WebMethod(true)]
        public static dynamic GetAllpatientsFillter3(string mob1)
        {


            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;
          

            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_SearchPatientMob1"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("P_mob1", OracleDbType.Varchar2).Value = mob1;
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);



            List<Funsearchtxt> vp = new List<Funsearchtxt>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                Funsearchtxt v = new Funsearchtxt();
                v.id = dr["PF_SEQ"].ToString();
                v.fileNo = dr["FILE_NO"].ToString();
                v.name_en = dr["NAME"].ToString();
                v.name_ar = dr["NAME_AR"].ToString();
                v.mobile = dr["PATIENT_MOBILE"].ToString();
                v.civil = dr["CIVIL_ID"].ToString();
                vp.Add(v);

            }
            return vp;
        }


        [WebMethod(true)]
        public static dynamic GetAllpatientsFillter4(string civilID)
        {


            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;
           

            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_SearchPatientcivilID"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("P_civilID", OracleDbType.Varchar2).Value = civilID;
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);



            List<Funsearchtxt> vp = new List<Funsearchtxt>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                Funsearchtxt v = new Funsearchtxt();
                v.id = dr["PF_SEQ"].ToString();
                v.fileNo = dr["FILE_NO"].ToString();
                v.name_en = dr["NAME"].ToString();
                v.name_ar = dr["NAME_AR"].ToString();
                v.mobile = dr["PATIENT_MOBILE"].ToString();
                v.civil = dr["CIVIL_ID"].ToString();
                vp.Add(v);

            }
            return vp;
        }



    }
}