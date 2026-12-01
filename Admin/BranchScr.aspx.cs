using Oracle.ManagedDataAccess.Client;
using System;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Web.UI.WebControls;

namespace NEWDMS.Admin
{
    public partial class BranchScr : System.Web.UI.Page
    {
        ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
      
        protected void Page_Load(object sender, EventArgs e)
        {
           var g_IsLoggedIn = Session["Uname"] == null ? false : true;

            if (!g_IsLoggedIn)
            {
                Response.Redirect("/Login.aspx", true);
            }

            if (!IsPostBack)
            {
                Bind();
            }
        }



        protected void SaveBranches_Click(object sender, EventArgs e)
        {

            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;
            try {


                
                conn.Open();

                if (HDDID.Value == string.Empty)
            {

               DataSet1TableAdapters.QueriesTableAdapter ds = new DataSet1TableAdapters.QueriesTableAdapter();
               var BRANCHNO = ds.GetMaxBranchID();

                OracleCommand INSERTVisit = new OracleCommand("INSERT INTO BRANCHES (BRANCH_NO,BRANCH_NAME,BRANCH_NAME_AR,PHONE,PHONE2,FAX,PAY_SAL,REAL_BRANCH) VALUES ('"
                    + BRANCHNO + "','"
                    + txtBranchen.Text + "','"
                    + txtBranchar.Text + "','"
                    + txtPhone.Text + "','"
                    + txtPhone2.Text + "','"
                    + txtfax.Text + "','"
                    + (CheckPayment.Checked ? 1 : 0) + "','"
                    + (CheckReallyBranch.Checked ? "N" : "Y") + "')");

                INSERTVisit.Connection = conn;
                INSERTVisit.CommandType = CommandType.Text;
                INSERTVisit.ExecuteNonQuery();
                Response.Write("<script>alert('Data Successfuly');</script>");
            }
            else
            {
                OracleCommand UpdateBranch = new OracleCommand("UPDATE BRANCHES SET BRANCH_NAME = '" + txtBranchen.Text + "',BRANCH_NAME_AR='"+ txtBranchar.Text + "',PHONE='"+ txtPhone.Text + "',PHONE2 = '"+ txtPhone2.Text + "',FAX='"+ txtfax.Text + "',PAY_SAL='"+(CheckPayment.Checked ? 1 : 0) + "',REAL_BRANCH ='"+ (CheckReallyBranch.Checked ? "N" : "Y") + "' WHERE BRANCH_NO = '" + HDDID.Value + "'  ", conn);
                UpdateBranch.Connection = conn;
                UpdateBranch.CommandType = CommandType.Text;
                UpdateBranch.ExecuteNonQuery();
                Response.Write("<script>alert('Update Data Successfuly');</script>");

            }

            Bind();
            Clear();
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


        private void Bind()
        {

            DataSet1TableAdapters.BRANCHESTableAdapter da = new DataSet1TableAdapters.BRANCHESTableAdapter();

            var branchesites = from b in da.GetAllBranche().ToList()
                               select new
                               {
                                   ID = b.BRANCH_NO,
                                   name_ar = b.BRANCH_NAME_AR,
                                   name_en = b.BRANCH_NAME,
                                   Phone = b.PHONE,
                                   phone2 = b.PHONE2 ,
                                   fax = b.FAX,
                                   pay_salary = b.PAY_SAL == 1 ? true : false ,
                                   IS_Branch = b.REAL_BRANCH == "N" ? true : false 
                               };
            allGridView.DataSource = branchesites.ToList();
            allGridView.DataBind();
           
            if (allGridView.Rows.Count > 0)
                allGridView.HeaderRow.TableSection = TableRowSection.TableHeader;
        }


        protected void LinkButtonEdit_Click(object sender, EventArgs e)
        {
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;
            conn.Open();

            try { 

            string id = ((LinkButton)sender).CommandArgument;
            DataSet ds = new DataSet();
            OracleDataAdapter da = new OracleDataAdapter("SELECT * FROM BRANCHES  WHERE  BRANCH_NO = '" + int.Parse(id) +"' " , conn);
            da.Fill(ds);

            string namear = ds.Tables[0].Rows[0]["BRANCH_NAME_AR"].ToString();
            string nameen = ds.Tables[0].Rows[0]["BRANCH_NAME"].ToString();
            string Phone = ds.Tables[0].Rows[0]["Phone"].ToString();
            string phone2 = ds.Tables[0].Rows[0]["phone2"].ToString();
            string FAX = ds.Tables[0].Rows[0]["FAX"].ToString();
            string PAYSAL = ds.Tables[0].Rows[0]["PAY_SAL"].ToString();
            string REALBRANCH = ds.Tables[0].Rows[0]["REAL_BRANCH"].ToString();


            txtBranchar.Text = namear;
            txtBranchen.Text = nameen;
            txtPhone.Text = Phone;
            txtPhone2.Text = phone2;
            txtfax.Text = FAX;
            CheckPayment.Checked = PAYSAL == "1" ? true : false;
            CheckReallyBranch.Checked = REALBRANCH == "N" ? true : false;

            HDDID.Value = id;

            if (allGridView.Rows.Count > 0)
                allGridView.HeaderRow.TableSection = TableRowSection.TableHeader;
            }
            catch (System.Data.ConstraintException ex)
            {
                Console.WriteLine("Exception of type {0} occurred.", ex.GetType());
            }

            conn.Close();

        }

        protected void LinkButtonDelete_Click(object sender, EventArgs e)
        {
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            try
            {
                conn.Open();
            
            string id = ((LinkButton)sender).CommandArgument;
            OracleCommand Delete = new OracleCommand("DELETE FROM BRANCHES WHERE  BRANCH_NO = '" + int.Parse(id) + "' ");
            Delete.Connection = conn;
            Delete.CommandType = CommandType.Text;
            Delete.ExecuteNonQuery();

            int rowsAffected = Delete.ExecuteNonQuery();
            if (rowsAffected == 0 ) {

                Response.Write("<script>alert('Item Deleted Successfuly');</script>");
                Bind();
            }

            }
            catch (System.Data.ConstraintException ex)
            {
                Console.WriteLine("Exception of type {0} occurred.",ex.GetType());
            }
            Session.ToString();
            conn.Close();


        }



        private void Clear()
        {

            txtBranchar.Text = "";
            txtBranchen.Text = "";
            txtPhone.Text = "";
            txtPhone2.Text = "";
            txtfax.Text = "";
            CheckPayment.Checked = false;
            CheckReallyBranch.Checked = false;
            HDDID.Value = "";
        }

        protected void BtnNew_Click(object sender, EventArgs e)
        {
            HDDID.Value = "";
            Clear();
            if (allGridView.Rows.Count > 0)
                allGridView.HeaderRow.TableSection = TableRowSection.TableHeader;

        }
    }
}