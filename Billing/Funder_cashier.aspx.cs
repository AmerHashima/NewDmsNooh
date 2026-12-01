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
    public partial class Funder_cashier : System.Web.UI.Page
    {
        public class FunsearchtxtsFunder
        {
            public string PT_SEQ { get; set; }
            public string NAME { get; set; }
            public string PROVIDER_ID { get; set; }
            public string AMOUNT { get; set; }
            public string APPROVED { get; set; }
            public string COLLECTED { get; set; }
            public string CREATED_BY { get; set; }
            public string CREATED_DATE { get; set; }
            public string TREAT_DESC { get; set; }
            public string SESSION_NO { get; set; }
            public string COLLECTED_DATE { get; set; }
            public string APPROVED_DATE { get; set; }
            public string UPDATED_BY { get; set; }
            public string UPDATED_DATE { get; set; }
            public string ADD_PERS { get; set; }

        }
        ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
        DataSet1TableAdapters.QueriesTableAdapter Qu = new DataSet1TableAdapters.QueriesTableAdapter();
        protected void Page_Load(object sender, EventArgs e)
        {

            if (!IsPostBack)
            {

                RequestNo.Text = Qu.getMaxFunderNo().ToString();
                Bind();
                createby.Text = HttpContext.Current.Session["NAME_Emp"].ToString();
                createdate.Text = DateTime.Now.ToString("dd/MM/yyyy");

            }
        }





        private void Bind()
        {
            DataSet1TableAdapters.FUNDERSTableAdapter da = new DataSet1TableAdapters.FUNDERSTableAdapter();

            DropFunder.DataSource = da.GetFunderComp();
            DropFunder.DataTextField = "PROVIDER_NAME_EN";
            DropFunder.DataValueField = "PROVIDER_ID";
            DropFunder.DataBind();
           // DropFunder.Items.Insert(0, new ListItem(" ", "-1"));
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
                v.name_ar = dr["NAME_AR"].ToString();
                v.mobile = dr["PATIENT_MOBILE"].ToString();
                v.civil = dr["CIVIL_ID"].ToString();
                vp.Add(v);

            }

            return vp;


        }


        [WebMethod(true)]
        public static dynamic GetpatientsFunder(int fileNo)
        {


            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;


            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_SearchPatientFileNoFunder"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("P_fileNo", OracleDbType.Int32).Value = fileNo;
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);

            List<FunsearchtxtsFunder> vp = new List<FunsearchtxtsFunder>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                FunsearchtxtsFunder v = new FunsearchtxtsFunder();
                v.PT_SEQ = dr["PT_SEQ"].ToString();
                v.NAME = dr["NAME"].ToString();
                v.PROVIDER_ID = dr["PROVIDER_ID"].ToString();
                v.AMOUNT = dr["AMOUNT"].ToString();
                v.APPROVED = dr["APPROVED"].ToString();
                v.COLLECTED = dr["COLLECTED"].ToString();
                v.CREATED_BY = dr["CREATED_BY"].ToString();
                v.CREATED_DATE = Convert.ToDateTime(dr["CREATED_DATE"]).ToString("dd/MM/yyyy", CultureInfo.InvariantCulture);
                v.TREAT_DESC = dr["TREAT_DESC"].ToString();
                v.SESSION_NO = dr["SESSION_NO"].ToString();
                v.COLLECTED_DATE = dr["COLLECTED_DATE"].ToString() == "" ? "" : Convert.ToDateTime(dr["COLLECTED_DATE"]).ToString("dd/MM/yyyy", CultureInfo.InvariantCulture);
                v.APPROVED_DATE = dr["APPROVED_DATE"].ToString() == "" ? "" : Convert.ToDateTime(dr["APPROVED_DATE"]).ToString("dd/MM/yyyy", CultureInfo.InvariantCulture);
                v.UPDATED_BY = dr["UPDATED_BY"].ToString();
                v.UPDATED_DATE = dr["UPDATED_DATE"].ToString() == "" ? "" : Convert.ToDateTime(dr["UPDATED_DATE"]).ToString("dd/MM/yyyy", CultureInfo.InvariantCulture);
                v.ADD_PERS = dr["ADD_PERS"].ToString();
                vp.Add(v);

            }

            return vp;


        }

        protected void FunderRequest1_Click(object sender, EventArgs e)
        {
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;
            try
            {



                conn.Open();
                if (HDDID.Value == string.Empty)
                {
                    OracleCommand INSERTVisit = new OracleCommand("INSERT INTO FUNDER_REQUEST (PT_SEQ,PROVIDER_ID,PF_SEQ,AMOUNT,APPROVED,COLLECTED,BRANCH_NO,CREATED_BY,CREATED_DATE,TREAT_DESC,SESSION_NO,ADD_PERS) VALUES ('"
                            + RequestNo.Text + "','"
                            + DropFunder.SelectedValue + "','"
                            + txt_FileNo.Text + "','"
                            + RequestedAmount.Text + "','N','N','"
                            + HttpContext.Current.Session["UserBranch"].ToString() + "','"
                            + createby.Text + "',to_date('" + createdate.Text + "', 'DD/MM/YYYY'),'"
                            + TextBox21.Text + "','"
                            + dropgender.SelectedValue + "','"+RadioButtonAdd10.SelectedValue  + "' )");

                    INSERTVisit.Connection = conn;
                    INSERTVisit.CommandType = CommandType.Text;
                    INSERTVisit.ExecuteNonQuery();
                    Response.Write("<script>alert('Data Successfuly');</script>");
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