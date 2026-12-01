using Oracle.ManagedDataAccess.Client;
using System;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Web.UI.WebControls;

namespace NEWDMS.Admin
{
    public partial class Treatments : System.Web.UI.Page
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
                txtNO.Text = Qu.GetMaxTreatmentID().ToString();

                Bind();
                BindDropcategoryID();
                BindDropLapOperation();
            }
        }





        private void BindDropcategoryID()
        {
            DataSet1TableAdapters.TREATMENT_CATTableAdapter da = new DataSet1TableAdapters.TREATMENT_CATTableAdapter();

            DropCategoryID.DataSource = da.GetAllTreatCat();
            DropCategoryID.DataTextField = "CAT_NAME_EN";
            DropCategoryID.DataValueField = "CAT_ID";
            DropCategoryID.DataBind();
            DropCategoryID.Items.Insert(0, new ListItem("All Categories", ""));
        }


        private void BindDropLapOperation()
        {
            DataSet1TableAdapters.LAB_OPERATIONTableAdapter da = new DataSet1TableAdapters.LAB_OPERATIONTableAdapter();

            var labop = da.GetAllLAb_opration().Where(a => a.ACTIVE == "Y").ToList();
            DropLapOperation.Items.Clear();

            foreach (var item in labop)
            {
                DropLapOperation.Items.Add(new ListItem(item.LAP_OPERATION_DESC_EN + " ( " + (item.LAP_OPERATION_FEES) + " KD )", item.LAB_OPERATION_ID.ToString()));
            }
            DropLapOperation.Items.Insert(0, new ListItem("All Lab Operation", ""));

        }

        private void Bind()
        {

            DataSet1TableAdapters.TREATMENTSTableAdapter da = new DataSet1TableAdapters.TREATMENTSTableAdapter();


            var branchesites = from b in da.GetAllTreatment().ToList()
                               select new
                               {
                                   ID = b.TREATMENT_ID,
                                   CodeNo = b.TREATMENT_CODE,
                                   Cat = b.CAT_ID == "" ? "" : Qu.GetCatTreatment(decimal.Parse(b.CAT_ID)),
                                   EnName = b.TREATMENT_DESC_ENG,
                                   ArName = b.TREATMENT_DESC_ARB,
                                   Price = b.TREATMENT_PRICE,
                                   InsuPrice = b.TREATMENT_INSU_PRICE,
                                   cost = b.TREATMENT_COAST,
                                   LabOpere = b.LAB_OPERATION_ID == "" ? "" : Qu.GetLabTreatment(decimal.Parse(b.LAB_OPERATION_ID)),
                                   LabOperePrice = b.LAB_OPERATION_ID == "" ? null : " ( " + Qu.GetLabTreatmentPrice(decimal.Parse(b.LAB_OPERATION_ID)) + " KD )",
                                   IS_ACTIVE = b.ACTIVE == "Y" ? true : false
                               };
            allGridView.DataSource = branchesites.ToList();
            allGridView.DataBind();

            if (allGridView.Rows.Count > 0)
                allGridView.HeaderRow.TableSection = TableRowSection.TableHeader;
        }




        protected void SaveTreatment_Click(object sender, EventArgs e)
        {

            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;
            try
            {



                conn.Open();

                if (HDDID.Value == string.Empty)
                {



                    OracleCommand INSERTVisit = new OracleCommand("INSERT INTO TREATMENTS (TREATMENT_ID,TREATMENT_DESC_ENG,TREATMENT_DESC_ARB,TREATMENT_PRICE,TREATMENT_COAST,TREATMENT_INSU_PRICE,LAB_OPERATION_ID,ACTIVE,CAT_ID,TREATMENT_CODE) VALUES ('"
                        + txtNO.Text + "','"
                        + txtEnNAme.Text + "','"
                        + txtArNAme.Text + "','"
                        + txtPrice.Text + "','"
                        + txtCost.Text + "','"
                        + txtInsPrice.Text + "','"
                        + DropLapOperation.SelectedValue + "','"
                        + (txtActive.Checked ? "Y" : "N") + "','"
                        + DropCategoryID.SelectedValue + "','"
                        + txtCode.Text + "' )");

                    INSERTVisit.Connection = conn;
                    INSERTVisit.CommandType = CommandType.Text;
                    INSERTVisit.ExecuteNonQuery();
                    Response.Write("<script>alert('Data Successfuly');</script>");
                }
                else
                {
                    OracleCommand UpdateBranch = new OracleCommand("UPDATE TREATMENTS SET TREATMENT_DESC_ENG = '" + txtEnNAme.Text + "',TREATMENT_DESC_ARB='" + txtArNAme.Text + "',TREATMENT_PRICE='" + txtPrice.Text + "',TREATMENT_COAST = '" + txtCost.Text + "',TREATMENT_INSU_PRICE='" + txtInsPrice.Text + "',LAB_OPERATION_ID='" + DropLapOperation.SelectedValue + "',ACTIVE ='" + (txtActive.Checked ? "Y" : "N") + "' , CAT_ID ='" + DropCategoryID.SelectedValue + "' , TREATMENT_CODE='" + txtCode.Text + "' WHERE TREATMENT_ID = '" + HDDID.Value + "'  ", conn);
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
                OracleDataAdapter da = new OracleDataAdapter("SELECT * FROM TREATMENTS  WHERE  TREATMENT_ID = '" + int.Parse(id) + "' ", conn);
                da.Fill(ds);


                string PtxtID = ds.Tables[0].Rows[0]["TREATMENT_ID"].ToString();
                string PtxtCode = ds.Tables[0].Rows[0]["TREATMENT_CODE"].ToString();
                string PDropCategoryID = ds.Tables[0].Rows[0]["CAT_ID"].ToString();
                string PtxtEnNAme = ds.Tables[0].Rows[0]["TREATMENT_DESC_ENG"].ToString();
                string ptxtArNAme = ds.Tables[0].Rows[0]["TREATMENT_DESC_ARB"].ToString();
                string PtxtPrice = ds.Tables[0].Rows[0]["TREATMENT_PRICE"].ToString();
                string PtxtInsPrice = ds.Tables[0].Rows[0]["TREATMENT_INSU_PRICE"].ToString();
                string PtxtCost = ds.Tables[0].Rows[0]["TREATMENT_COAST"].ToString();
                string PDropLapOperation = ds.Tables[0].Rows[0]["LAB_OPERATION_ID"].ToString();
                string PtxtActive = ds.Tables[0].Rows[0]["ACTIVE"].ToString();

                txtNO.Text = PtxtID;
                txtCode.Text = PtxtCode;
                DropCategoryID.SelectedValue = PDropCategoryID;
                txtEnNAme.Text = PtxtEnNAme;
                txtArNAme.Text = ptxtArNAme;
                txtPrice.Text = PtxtPrice;
                txtInsPrice.Text = PtxtInsPrice;
                txtCost.Text = PtxtCost;
                DropLapOperation.SelectedValue = PDropLapOperation;
                txtActive.Checked = PtxtActive == "Y" ? true : false;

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
                OracleCommand Delete = new OracleCommand("DELETE FROM TREATMENTS WHERE  TREATMENT_ID = '" + int.Parse(id) + "' ");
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
            txtCode.Text = "";
            txtEnNAme.Text = "";
            txtArNAme.Text = "";
            txtPrice.Text = "";
            txtInsPrice.Text = "";
            txtCost.Text = "";
            DropCategoryID.SelectedValue = "";
            DropLapOperation.SelectedValue = "";
            txtActive.Checked = false;

            txtNO.Text = Qu.GetMaxTreatmentID().ToString();
        }

    }
}