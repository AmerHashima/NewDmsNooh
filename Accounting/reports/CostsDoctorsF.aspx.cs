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
    public partial class CostsDoctorsF : System.Web.UI.Page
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
                
                BindBranches();
            }

        }



        [WebMethod(true)]
        public static dynamic DoctorCost(int[] ddlBranches)
        {


            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            List<FunGetDoctor> vp = new List<FunGetDoctor>();
            int[] branches = ddlBranches == null || ddlBranches.Length == 0 || ddlBranches.Contains(-1)
                ? new[] { -1 }
                : ddlBranches.Distinct().ToArray();

            foreach (int branch in branches)
            {
                DataSet ds = new DataSet();
                OracleCommand cmd = new OracleCommand("SP_getDoctors", conn);
                OracleDataAdapter adap = new OracleDataAdapter(cmd);
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.Add("P_Branch", OracleDbType.Int32).Value = branch;
                cmd.Parameters.Add("CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
                adap.Fill(ds);

                if (ds.Tables.Count == 0)
                {
                    continue;
                }

                foreach (DataRow dr in ds.Tables[0].Rows)
                {
                    vp.Add(new FunGetDoctor
                    {
                        EMP_NAME_AR = dr["EMP_NAME"].ToString(),
                        EMP_ID = dr["EMP_ID"].ToString()
                    });
                }
            }


            return vp.GroupBy(d => d.EMP_ID).Select(g => g.First()).OrderBy(d => d.EMP_NAME_AR).ToList();


        }

        private void BindBranches()
        {
            DataSet1TableAdapters.BRANCHESTableAdapter da = new DataSet1TableAdapters.BRANCHESTableAdapter();


          ///  if (HttpContext.Current.Session["ALLBRANCH"].ToString() == "Y")
          //  {
                ddlBranch.DataSource = da.GetAllBranche().Where(a => a.REAL_BRANCH == "Y");
                ddlBranch.DataTextField = "BRANCH_NAME";
                ddlBranch.DataValueField = "BRANCH_NO";
                ddlBranch.DataBind();
                ddlBranch.Items.Insert(0, new ListItem("All Branch", "-1"));
          //  }
            //else
            //{
            //    ddlBranch.DataSource = da.GetAllBranche().Where(a => a.REAL_BRANCH == "Y" && a.BRANCH_NO == int.Parse(HttpContext.Current.Session["UserBranch"].ToString()));
            //    ddlBranch.DataTextField = "BRANCH_NAME";
            //    ddlBranch.DataValueField = "BRANCH_NO";
            //    ddlBranch.DataBind();
            //}



        }
    }
}
