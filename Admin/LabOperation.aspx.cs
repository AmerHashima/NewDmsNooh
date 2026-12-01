using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace NEWDMS.Admin
{
    public partial class LabOperation : System.Web.UI.Page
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
                txtNO.Text = Qu.GetMaxLabOpID().ToString();

                Bind();

            }

        }


        private void Bind()
        {

            DataSet1TableAdapters.LAB_OPERATIONTableAdapter da = new DataSet1TableAdapters.LAB_OPERATIONTableAdapter();
            var branchesites = from b in da.GetAllLAb_opration().ToList()
                               select new
                               {
                                   ID = b.LAB_OPERATION_ID,
                                   name_en = b.LAP_OPERATION_DESC_EN,
                                   name_ar = b.LAP_OPERATION_DESC_AR,
                                   Price = b.LAP_OPERATION_FEES,
                                   ExPrice = b.LAP_OPERATION_FEES_EX,
                                   Ready = b.DAYS,
                                   IS_ACTIVE = b.ACTIVE == "Y" ? true : false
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

                    OracleCommand INSERTVisit = new OracleCommand("INSERT INTO LAB_OPERATION (LAB_OPERATION_ID,LAP_OPERATION_DESC_EN,LAP_OPERATION_DESC_AR,LAP_OPERATION_FEES,DAYS,LAP_OPERATION_FEES_EX,ACTIVE) VALUES ('"
                        + txtNO.Text + "','"
                        + txtEnNAme.Text + "','"
                        + txtArNAme.Text + "','"
                        + txtPrice.Text + "','"
                        + txtToReady.Text + "','"
                        + txtExPrice.Text + "','"
                        + (txtActive.Checked ? "Y" : "N") + "' )");

                    INSERTVisit.Connection = conn;
                    INSERTVisit.CommandType = CommandType.Text;
                    INSERTVisit.ExecuteNonQuery();
                    Response.Write("<script>alert('Data Successfuly');</script>");
                }
                else
                {
                    OracleCommand UpdateBranch = new OracleCommand("UPDATE LAB_OPERATION SET LAP_OPERATION_DESC_EN = '" + txtEnNAme.Text + "',LAP_OPERATION_DESC_AR='" + txtArNAme.Text + "' ,LAP_OPERATION_FEES = '" + txtPrice.Text + "',DAYS= '" + txtToReady.Text + "' ,LAP_OPERATION_FEES_EX='" + txtExPrice.Text + "',ACTIVE='" + (txtActive.Checked ? "Y" : "N") + "' WHERE LAB_OPERATION_ID = '" + HDDID.Value + "'  ", conn);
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
                OracleDataAdapter da = new OracleDataAdapter("SELECT * FROM LAB_OPERATION  WHERE  LAB_OPERATION_ID = '" + int.Parse(id) + "' ", conn);
                da.Fill(ds);



                string PtxtCode = ds.Tables[0].Rows[0]["LAB_OPERATION_ID"].ToString();
                string PtxtEnNAme = ds.Tables[0].Rows[0]["LAP_OPERATION_DESC_EN"].ToString();
                string ptxtArNAme = ds.Tables[0].Rows[0]["LAP_OPERATION_DESC_AR"].ToString();
                string ptxtPrice = ds.Tables[0].Rows[0]["LAP_OPERATION_FEES"].ToString();
                string ptxtToReady = ds.Tables[0].Rows[0]["DAYS"].ToString();
                string ptxtExPrice = ds.Tables[0].Rows[0]["LAP_OPERATION_FEES_EX"].ToString();
                string ptxtActive = ds.Tables[0].Rows[0]["ACTIVE"].ToString();

                txtNO.Text = PtxtCode;
                txtEnNAme.Text = PtxtEnNAme;
                txtArNAme.Text = ptxtArNAme;
                txtPrice.Text  = ptxtPrice;
                txtToReady.Text = ptxtToReady;
                txtExPrice.Text = ptxtExPrice;
                txtActive.Checked = ptxtActive == "Y" ? true : false;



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
                OracleCommand Delete = new OracleCommand("DELETE FROM LAB_OPERATION WHERE  LAB_OPERATION_ID = '" + int.Parse(id) + "' ");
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
            txtPrice.Text = "";
            txtExPrice.Text = "";
            txtToReady.Text = "";
            txtActive.Checked = false;
            txtNO.Text = Qu.GetMaxLabOpID().ToString();
        }

    }
}