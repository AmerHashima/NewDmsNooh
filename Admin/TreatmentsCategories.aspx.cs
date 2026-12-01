using Oracle.ManagedDataAccess.Client;
using System;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Web.UI.WebControls;

namespace NEWDMS.Admin
{
    public partial class TreatmentsCategories : System.Web.UI.Page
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
                txtNO.Text = Qu.GetMaxCatTreatment().ToString();
                Bind();
                
            }
        }


        private void Bind()
        {

            DataSet1TableAdapters.TREATMENT_CATTableAdapter da = new DataSet1TableAdapters.TREATMENT_CATTableAdapter();
            var branchesites = from b in da.GetAllTreatCat().ToList()
                               select new
                               {
                                   ID = b.CAT_ID,
                                   name_en = b.CAT_NAME_EN,
                                   name_ar = b.CAT_NAME_AR,
                                 
                               };
            allGridView.DataSource = branchesites.ToList();
            allGridView.DataBind();

            if (allGridView.Rows.Count > 0)
                allGridView.HeaderRow.TableSection = TableRowSection.TableHeader;
        }


        protected void SaveNationalities_Click(object sender, EventArgs e)
        {
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;
            try
            {



                conn.Open();

                if (HDDID.Value == string.Empty)
                {



                    OracleCommand INSERTVisit = new OracleCommand("INSERT INTO TREATMENT_CAT (CAT_ID,CAT_NAME_EN,CAT_NAME_AR) VALUES ('"
                        + txtNO.Text + "','"
                        + txtEnNAme.Text + "','"
                        + txtArNAme.Text + "' )");

                    INSERTVisit.Connection = conn;
                    INSERTVisit.CommandType = CommandType.Text;
                    INSERTVisit.ExecuteNonQuery();
                    Response.Write("<script>alert('Data Successfuly');</script>");
                }
                else
                {
                    OracleCommand UpdateBranch = new OracleCommand("UPDATE TREATMENT_CAT SET CAT_NAME_EN = '" + txtEnNAme.Text + "',CAT_NAME_AR='" + txtArNAme.Text + "' WHERE CAT_ID = '" + HDDID.Value + "'  ", conn);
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
                OracleDataAdapter da = new OracleDataAdapter("SELECT * FROM TREATMENT_CAT  WHERE  CAT_ID = '" + int.Parse(id) + "' ", conn);
                da.Fill(ds);



                string PtxtCode = ds.Tables[0].Rows[0]["CAT_ID"].ToString();
                string PtxtEnNAme = ds.Tables[0].Rows[0]["CAT_NAME_EN"].ToString();
                string ptxtArNAme = ds.Tables[0].Rows[0]["CAT_NAME_AR"].ToString();



                txtNO.Text = PtxtCode;
                txtEnNAme.Text = PtxtEnNAme;
                txtArNAme.Text = ptxtArNAme;
               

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
                OracleCommand Delete = new OracleCommand("DELETE FROM TREATMENT_CAT WHERE  CAT_ID = '" + int.Parse(id) + "' ");
                Delete.Connection = conn;
                Delete.CommandType = CommandType.Text;
                Delete.ExecuteNonQuery();

                int rowsAffected = Delete.ExecuteNonQuery();
                if (rowsAffected == 0)
                {

                    Response.Write("<script>alert('Item Deleted Successfuly');</script>");
                    Bind();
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
            txtEnNAme.Text = "";
            txtArNAme.Text = "";
            txtNO.Text = Qu.GetMaxCatTreatment().ToString();
        }
    }
}