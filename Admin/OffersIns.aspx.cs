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
    public partial class OffersIns : System.Web.UI.Page 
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
                FunInsComp();
                OFFERID.Text = Qu.GetMaxOfferID().ToString();

            }
        }


        

              private void FunInsComp()
        {
            DataSet1TableAdapters.COMP_OFFERSTableAdapter da = new DataSet1TableAdapters.COMP_OFFERSTableAdapter();

            DropInsComp.DataSource = da.GetAllInsuCompanies();
            DropInsComp.DataTextField = "COMP_NAME_A";
            DropInsComp.DataValueField = "COMP_ID";
            DropInsComp.DataBind();

        }

        private void Bind()
        {

            DataSet1TableAdapters.COMP_OFFERS_DETAILSTableAdapter da = new DataSet1TableAdapters.COMP_OFFERS_DETAILSTableAdapter();
            DataSet1TableAdapters.COMP_OFFERSTableAdapter das = new DataSet1TableAdapters.COMP_OFFERSTableAdapter();

            var InsuranceProcedure = from b in da.GetAllCompOfferDetails().ToList()
                                     select new
                                     {
                                         OFFERID = b.OFFER_ID,
                                         COMPID = b.COMP_ID,
                                         CompName = das.GetAllInsuCompanies().Where(a=> a.COMP_ID == b.COMP_ID).FirstOrDefault().COMP_NAME_A,
                                         OFFERDESC = b.OFFER_DESC,
                                         OFFERSTARTDATE = b.OFFER_START_DATE.ToString("dd/MM/yyyy"),
                                         OFFERENDDATE = b.OFFER_END_DATE.ToString("dd/MM/yyyy"),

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

                    DateTime Startdate = WebHelper.DateFormat(txtStartDate.Text);
                    DateTime Enddate = WebHelper.DateFormat(txtEndDate.Text);

                    OracleCommand INSERTVisit = new OracleCommand("INSERT INTO COMP_OFFERS_DETAILS (OFFER_ID,COMP_ID,OFFER_DESC,OFFER_START_DATE,OFFER_END_DATE) VALUES ('"
                        + OFFERID.Text + "','"
                        + DropInsComp.SelectedValue + "','"
                        + Message_Box.Text + "','"
                        + Startdate.ToString("dd-MMM-yyyy") + "','"
                        + Enddate.ToString("dd-MMM-yyyy") + "')");

                    INSERTVisit.Connection = conn;
                    INSERTVisit.CommandType = CommandType.Text;
                    INSERTVisit.ExecuteNonQuery();
                    Response.Write("<script>alert('Data Successfuly');</script>");
                }
                else
                {
                    DateTime Startdate = WebHelper.DateFormat(txtStartDate.Text);
                    DateTime Enddate = WebHelper.DateFormat(txtEndDate.Text);

                    OracleCommand UpdateBranch = new OracleCommand("UPDATE COMP_OFFERS_DETAILS SET COMP_ID = '" + DropInsComp.SelectedValue + "',OFFER_DESC='" + Message_Box.Text + "',OFFER_START_DATE = '" + Startdate.ToString("dd-MMM-yyyy") + "',OFFER_END_DATE = '" + Enddate.ToString("dd-MMM-yyyy") + "' WHERE OFFER_ID = '" + HDDID.Value + "'  ", conn);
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
                OracleDataAdapter da = new OracleDataAdapter("SELECT * FROM COMP_OFFERS_DETAILS  WHERE  OFFER_ID = '" + int.Parse(id) + "' ", conn);
                da.Fill(ds);

                string COMP_ID = ds.Tables[0].Rows[0]["COMP_ID"].ToString();
                string PtxtMessage_Box = ds.Tables[0].Rows[0]["OFFER_DESC"].ToString();
                string PtxtOFFERSTARTDATE = Convert.ToDateTime(ds.Tables[0].Rows[0]["OFFER_START_DATE"].ToString()).ToString("dd/MM/yyyy");
                string PtxtOFFEREndDATE = Convert.ToDateTime(ds.Tables[0].Rows[0]["OFFER_END_DATE"].ToString()).ToString("dd/MM/yyyy");


                DropInsComp.SelectedValue = COMP_ID;
                Message_Box.Text = PtxtMessage_Box;
                txtStartDate.Text = PtxtOFFERSTARTDATE;
                txtEndDate.Text = PtxtOFFEREndDATE;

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
                OracleCommand Delete = new OracleCommand("DELETE FROM COMP_OFFERS_DETAILS WHERE  OFFER_ID = '" + int.Parse(id) + "' ");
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
            
            OFFERID.Text = Qu.GetMaxOfferID().ToString();
        }

    }
}