using Oracle.ManagedDataAccess.Client;
using System;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI.WebControls;

namespace NEWDMS.Admin
{
    public partial class InsuranceCompany : System.Web.UI.Page
    {
        ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
        DataSet1TableAdapters.QueriesTableAdapter Qu = new DataSet1TableAdapters.QueriesTableAdapter();

        protected void Page_Load(object sender, EventArgs e)
        {
            var g_IsLoggedIn = Session["Uname"] == null ? false : true;

            if (!g_IsLoggedIn)
            {
                Response.Redirect("/Login.aspx", true);
            }

            if (!IsPostBack)
            {
                CompID.Text = Qu.GetMaxCompNO().ToString();
                txtCreateBy.Text = HttpContext.Current.Session["Uname"].ToString();
                Bind();
               
            }
        }


        private void Bind()
        {

            DataSet1TableAdapters.COMP_OFFERSTableAdapter da = new DataSet1TableAdapters.COMP_OFFERSTableAdapter();

            var InsuranceProcedure = from b in da.GetAllInsuCompanies().ToList()
                                     select new
                                     {
                                         ID = b.COMP_ID,
                                         name_ar = b.COMP_NAME_A,
                                         name_en = b.COMP_NAME_E,
                                         CREATEDBY = b.CREATED_BY,
                                         CREATEDDATE = b.CREATED_DATE.ToString("dd/MM/yyyy"),

                                     };
            allGridView.DataSource = InsuranceProcedure.ToList();
            allGridView.DataBind();
            if (allGridView.Rows.Count > 0)
                allGridView.HeaderRow.TableSection = TableRowSection.TableHeader;

        }


        protected void SaveInsuranceCompany_Click(object sender, EventArgs e)
        {
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;
            try
            {

                conn.Open();

                if (HDDID.Value == string.Empty)
                {

                    DateTime date = WebHelper.DateFormat(txtCreateDate.Text);

                    OracleCommand INSERTVisit = new OracleCommand("INSERT INTO COMP_OFFERS (COMP_ID,COMP_NAME_E,COMP_NAME_A,CREATED_BY,CREATED_DATE) VALUES ('"
                        + CompID.Text + "','"
                        + txtname_en.Text + "','"
                        + txtname_ar.Text + "','"
                        + txtCreateBy.Text + "','"
                        + date.ToString("dd-MMM-yyyy") + "')");

                    INSERTVisit.Connection = conn;
                    INSERTVisit.CommandType = CommandType.Text;
                    INSERTVisit.ExecuteNonQuery();
                    Response.Write("<script>alert('Data Successfuly');</script>");
                }
                else
                {
                    DateTime dates = WebHelper.DateFormat(txtCreateDate.Text);
                    OracleCommand UpdateBranch = new OracleCommand("UPDATE COMP_OFFERS SET COMP_NAME_E = '" + txtname_en.Text + "',COMP_NAME_A='" + txtname_ar.Text + "',CREATED_BY ='" + HttpContext.Current.Session["Uname"].ToString() + "',CREATED_DATE = '" + dates.ToString("dd-MMM-yyyy") + "' WHERE COMP_ID = '" + HDDID.Value + "'  ", conn);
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

        protected void BtnNew_Click(object sender, EventArgs e)
        {
            HDDID.Value = "";
            Clear();
            if (allGridView.Rows.Count > 0)
                allGridView.HeaderRow.TableSection = TableRowSection.TableHeader;
        }

        protected void LinkButtonEdit_Click(object sender, EventArgs e)
        {
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;
            conn.Open();

            try
            {

                string id = ((LinkButton)sender).CommandArgument;
                DataSet ds = new DataSet();
                OracleDataAdapter da = new OracleDataAdapter("SELECT * FROM COMP_OFFERS  WHERE  COMP_ID = '" + int.Parse(id) + "' ", conn);
                da.Fill(ds);

                string COMP_ID = ds.Tables[0].Rows[0]["COMP_ID"].ToString();
                string PtxtEnNAme = ds.Tables[0].Rows[0]["COMP_NAME_E"].ToString();
                string ptxtArNAme = ds.Tables[0].Rows[0]["COMP_NAME_A"].ToString();
                string PtxtPrice = ds.Tables[0].Rows[0]["CREATED_BY"].ToString();
                string PtxtInsPrice = Convert.ToDateTime(ds.Tables[0].Rows[0]["CREATED_DATE"].ToString()).ToString("dd/MM/yyyy");


                CompID.Text = COMP_ID;
                txtname_en.Text = PtxtEnNAme;
                txtname_ar.Text = ptxtArNAme;
                txtCreateBy.Text = PtxtPrice;
                txtCreateDate.Text = PtxtInsPrice;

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
                OracleCommand Delete = new OracleCommand("DELETE FROM COMP_OFFERS WHERE  COMP_ID = '" + int.Parse(id) + "' ");
                Delete.Connection = conn;
                Delete.CommandType = CommandType.Text;
                Delete.ExecuteNonQuery();

                int rowsAffected = Delete.ExecuteNonQuery();
                if (rowsAffected == 0)
                {

                    Response.Write("<script>alert('Item Deleted Successfuly');</script>");
                    Bind();
                    Clear();
                }

            }
            catch (System.Data.ConstraintException ex)
            {
                Console.WriteLine("Exception of type {0} occurred.", ex.GetType());
            }
            Session.ToString();
            conn.Close();
        }


        private void Clear()
        {
            HDDID.Value = "";

            txtname_en.Text = "";
            txtname_ar.Text = "";
            txtCreateBy.Text = "";
            txtCreateDate.Text = "";
           
            CompID.Text = Qu.GetMaxCompNO().ToString();
        }

    }
}