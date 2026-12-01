using Oracle.ManagedDataAccess.Client;
using System;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Web.UI.WebControls;

namespace NEWDMS.Admin
{
    public partial class InsuranceProcedures : System.Web.UI.Page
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
                Bind();
                InsuranceCat();
            }
           
        }



        private void InsuranceCat()
        {
            DataSet1TableAdapters.INSURANCECATTableAdapter da = new DataSet1TableAdapters.INSURANCECATTableAdapter();

            selectCategory.DataSource = da.GetINSURANCECAT();
            selectCategory.DataTextField = "CATNAME";
            selectCategory.DataValueField = "CATNAME";
            selectCategory.DataBind();

        }


        private void Bind()
        {

            DataSet1TableAdapters.INSURANCE_PROCEDURETableAdapter da = new DataSet1TableAdapters.INSURANCE_PROCEDURETableAdapter();

            var InsuranceProcedure = from b in da.GetAllInsuranceProcedure().ToList()
                                     select new
                                     {
                                         ID = b.IP_SEQ,
                                         Category = b.CATEGORY,
                                         name_ar = b.IP_COMPANY_NAME_AR,
                                         name_en = b.IP_COMPANY_NAME,
                                         needApprove = b.IP_NEED_APPROVE,
                                         default_discount = b.IP_DEFAULT_DISCOUNT,
                                         collected_rate = b.IP_COLLECTED_RATE,

                                     };
            allGridView.DataSource = InsuranceProcedure.ToList();
            allGridView.DataBind();
            if (allGridView.Rows.Count > 0)
                allGridView.HeaderRow.TableSection = TableRowSection.TableHeader;

        }

      

        protected void SaveInsuranceProcedures_Click(object sender, EventArgs e)
        {
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;
            try
            {

                conn.Open();

                if (HDDID.Value == string.Empty)
                {

                    var ProID = Qu.GetMaxInsuProID();

                    OracleCommand INSERTVisit = new OracleCommand("INSERT INTO INSURANCE_PROCEDURE (IP_SEQ,CATEGORY,IP_COMPANY_NAME,IP_COMPANY_NAME_AR,IP_NEED_APPROVE,IP_DEFAULT_DISCOUNT,IP_COLLECTED_RATE) VALUES ('"
                        + ProID + "','"
                        + selectCategory.SelectedValue + "','"
                        + txtname_en.Text + "','"
                        + txtname_ar.Text + "','"
                        + DropNeedApprove.SelectedValue + "','"
                        + txtDefaultDiscount.Text + "','"
                        + txtCollectedRate.Text + "' )");

                    INSERTVisit.Connection = conn;
                    INSERTVisit.CommandType = CommandType.Text;
                    INSERTVisit.ExecuteNonQuery();
                    Response.Write("<script>alert('Data Successfuly');</script>");
                }
                else
                {
                    OracleCommand UpdateBranch = new OracleCommand("UPDATE INSURANCE_PROCEDURE SET CATEGORY = '" + selectCategory.SelectedValue + "',IP_COMPANY_NAME='" + txtname_en.Text + "' ,IP_COMPANY_NAME_AR = '" + txtname_ar.Text + "',IP_NEED_APPROVE= '" + DropNeedApprove.SelectedValue + "' ,IP_DEFAULT_DISCOUNT='" + txtDefaultDiscount.Text + "',IP_COLLECTED_RATE='" + txtCollectedRate.Text + "' WHERE IP_SEQ = '" + HDDID.Value + "'  ", conn);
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



     
        protected void LinkButtonEdit_Click(object sender, EventArgs e)
        {
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;
            conn.Open();

            try
            {

                string id = ((LinkButton)sender).CommandArgument;
                DataSet ds = new DataSet();
                OracleDataAdapter da = new OracleDataAdapter("SELECT * FROM INSURANCE_PROCEDURE  WHERE  IP_SEQ = '" + int.Parse(id) + "' ", conn);
                da.Fill(ds);



                string PtxtCode = ds.Tables[0].Rows[0]["CATEGORY"].ToString();
                string PtxtEnNAme = ds.Tables[0].Rows[0]["IP_COMPANY_NAME"].ToString();
                string ptxtArNAme = ds.Tables[0].Rows[0]["IP_COMPANY_NAME_AR"].ToString();
                string ptxtAPPROVE = ds.Tables[0].Rows[0]["IP_NEED_APPROVE"].ToString();
                string ptxtDISCOUNT = ds.Tables[0].Rows[0]["IP_DEFAULT_DISCOUNT"].ToString();
                string ptxttxtCollectedRate = ds.Tables[0].Rows[0]["IP_COLLECTED_RATE"].ToString();


                selectCategory.SelectedValue = PtxtCode;
                txtname_en.Text = PtxtEnNAme;
                txtname_ar.Text = ptxtArNAme;
                DropNeedApprove.SelectedValue = ptxtAPPROVE;
                txtDefaultDiscount.Text = ptxtDISCOUNT;
                txtCollectedRate.Text = ptxttxtCollectedRate;
               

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
                OracleCommand Delete = new OracleCommand("DELETE FROM INSURANCE_PROCEDURE WHERE  IP_SEQ = '" + int.Parse(id) + "' ");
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

        protected void BtnNew_Click(object sender, EventArgs e)
        {
            HDDID.Value = "";
            Clear();
            if (allGridView.Rows.Count > 0)
                allGridView.HeaderRow.TableSection = TableRowSection.TableHeader;
        }


        private void Clear()
        {
            HDDID.Value = "";
            //selectCategory.SelectedValue = "";
            txtname_en.Text = "";
            txtname_ar.Text = "";
            DropNeedApprove.SelectedValue = "-1";
            txtDefaultDiscount.Text = "";
            txtCollectedRate.Text = "";
            
        }

    }
}