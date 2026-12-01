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

namespace NEWDMS.Accounting.reports
{
    public partial class NewInsuranceDesreved : System.Web.UI.Page
    {
        class FunGetDoctor
        {
            public string EMP_NAME_AR { get; set; }
            public string EMP_ID { get; set; }
            public string IP_SEQ { get; set; }
            public string IP_COMPANY_NAME { get; set; }
        }


        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                FunNewInsuranceDesreved();
                BindBranches();
            }

        }



        [WebMethod(true)]
        public static dynamic DoctorDesreved(int ddlBranch)
        {


            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_getDoctors"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("P_Branch", OracleDbType.Int32).Value = ddlBranch;
            cmd.Parameters.Add("CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);

            List<FunGetDoctor> vp = new List<FunGetDoctor>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                FunGetDoctor v = new FunGetDoctor();
                v.EMP_NAME_AR = dr["EMP_NAME"].ToString();
                v.EMP_ID = dr["EMP_ID"].ToString();

                vp.Add(v);
            }



            return vp;


        }

        private void BindBranches()
        {
            DataSet1TableAdapters.BRANCHESTableAdapter da = new DataSet1TableAdapters.BRANCHESTableAdapter();


            if (HttpContext.Current.Session["ALLBRANCH"].ToString() == "Y")
            {
                ddlBranch.DataSource = da.GetAllBranche().Where(a => a.REAL_BRANCH == "Y");
                ddlBranch.DataTextField = "BRANCH_NAME";
                ddlBranch.DataValueField = "BRANCH_NO";
                ddlBranch.DataBind();
                ddlBranch.Items.Insert(0, new ListItem("All Branch", "-1"));
            }
            else
            {
                ddlBranch.DataSource = da.GetAllBranche().Where(a => a.REAL_BRANCH == "Y" && a.BRANCH_NO == int.Parse(HttpContext.Current.Session["UserBranch"].ToString()));
                ddlBranch.DataTextField = "BRANCH_NAME";
                ddlBranch.DataValueField = "BRANCH_NO";
                ddlBranch.DataBind();
            }



        }

        private void FunNewInsuranceDesreved()
        {


            DataSet1TableAdapters.INSURANCE_PROCEDURE1TableAdapter da = new DataSet1TableAdapters.INSURANCE_PROCEDURE1TableAdapter();

            DropInsCompany.DataSource = da.GetDISTINCT_INSURANCE();
            DropInsCompany.DataTextField = "CATEGORY";
            DropInsCompany.DataValueField = "CATEGORY";
            DropInsCompany.DataBind();
            DropInsCompany.Items.Insert(0, new ListItem("All Mother Insurance Company", "-1"));

        }


        [WebMethod(true)]
        public static dynamic InsuranceCompany(string Cat)
        {

            DataSet1TableAdapters.INSURANCE_PROCEDURETableAdapter da = new DataSet1TableAdapters.INSURANCE_PROCEDURETableAdapter();

            var branchesites = da.GetAllInsuranceProcedure().Where(a => a.CATEGORY == Cat).ToList();

            List<FunGetDoctor> vp = new List<FunGetDoctor>();

            foreach (DataRow dr in branchesites)
            {
                FunGetDoctor v = new FunGetDoctor();
                v.IP_COMPANY_NAME = dr["IP_COMPANY_NAME"].ToString();
                v.IP_SEQ = dr["IP_SEQ"].ToString();

                vp.Add(v);
            }

            return vp;



        }


    }
}