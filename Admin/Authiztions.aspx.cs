using Oracle.ManagedDataAccess.Client;
using System;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Web.UI.WebControls;

namespace NEWDMS.Admin
{
    public partial class Authiztions : System.Web.UI.Page
    {
        ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];

        protected void Page_Load(object sender, EventArgs e)
        {
            var g_IsLoggedIn = Session["Uname"] == null ? false : true;

            if (!g_IsLoggedIn)
            {
                Response.Redirect("/Login.aspx");
            }

            if (!IsPostBack)
            {
                BindCashierDiscount();
                BindCashierFreeOpen();
                BindRemovDraftSanad();
                BindCashierFreeBills();
                BindTransferPatient();
                BindRemoveCheck();

                DCashierDiscount();
                DCashierFreeOpen();
                DRemovDraftSanad();
                DCashierFreeBills();
                DTransferPatient();
                DRemoveCheck();
            }

        }




        private void DCashierDiscount()
        {
            DataSet1TableAdapters.USER_NAMESTableAdapter da = new DataSet1TableAdapters.USER_NAMESTableAdapter();

            DropCashierDiscount.DataSource = da.GetAllUsers();
            DropCashierDiscount.DataTextField = "USER_ID";
            DropCashierDiscount.DataValueField = "USER_ID";
            DropCashierDiscount.DataBind();
            DropCashierDiscount.Items.Insert(0, new ListItem("Select User", ""));

        }

        private void DCashierFreeOpen()
        {
            DataSet1TableAdapters.USER_NAMESTableAdapter da = new DataSet1TableAdapters.USER_NAMESTableAdapter();

            DropCashierFreeOpen.DataSource = da.GetAllUsers();
            DropCashierFreeOpen.DataTextField = "USER_ID";
            DropCashierFreeOpen.DataValueField = "USER_ID";
            DropCashierFreeOpen.DataBind();
            DropCashierFreeOpen.Items.Insert(0, new ListItem("Select User", ""));

        }


        private void DRemovDraftSanad()
        {
            DataSet1TableAdapters.USER_NAMESTableAdapter da = new DataSet1TableAdapters.USER_NAMESTableAdapter();

            DropRemovDraftSanad.DataSource = da.GetAllUsers();
            DropRemovDraftSanad.DataTextField = "USER_ID";
            DropRemovDraftSanad.DataValueField = "USER_ID";
            DropRemovDraftSanad.DataBind();
            DropRemovDraftSanad.Items.Insert(0, new ListItem("Select User", ""));

        }


        private void DCashierFreeBills()
        {
            DataSet1TableAdapters.USER_NAMESTableAdapter da = new DataSet1TableAdapters.USER_NAMESTableAdapter();

            DropCashierFreeBills.DataSource = da.GetAllUsers();
            DropCashierFreeBills.DataTextField = "USER_ID";
            DropCashierFreeBills.DataValueField = "USER_ID";
            DropCashierFreeBills.DataBind();
            DropCashierFreeBills.Items.Insert(0, new ListItem("Select User", ""));

        }

        private void DTransferPatient()
        {
            DataSet1TableAdapters.USER_NAMESTableAdapter da = new DataSet1TableAdapters.USER_NAMESTableAdapter();

            DropTransferPatient.DataSource = da.GetAllUsers();
            DropTransferPatient.DataTextField = "USER_ID";
            DropTransferPatient.DataValueField = "USER_ID";
            DropTransferPatient.DataBind();
            DropTransferPatient.Items.Insert(0, new ListItem("Select User", ""));

        }

        private void DRemoveCheck()
        {
            DataSet1TableAdapters.USER_NAMESTableAdapter da = new DataSet1TableAdapters.USER_NAMESTableAdapter();

            DropRemoveCheck.DataSource = da.GetAllUsers();
            DropRemoveCheck.DataTextField = "USER_ID";
            DropRemoveCheck.DataValueField = "USER_ID";
            DropRemoveCheck.DataBind();
            DropRemoveCheck.Items.Insert(0, new ListItem("Select User", ""));

        }



        private void BindCashierDiscount()
        {

            DataSet1TableAdapters.USER_DISCOUNTTableAdapter da = new DataSet1TableAdapters.USER_DISCOUNTTableAdapter();
            DataSet1TableAdapters.QueriesTableAdapter Emp = new DataSet1TableAdapters.QueriesTableAdapter();

            var branchesites = from b in da.GetAllCashierDis().ToList()
                               select new
                               {
                                   ID = b.USER_ID,
                                   devices_name = Emp.GetNameOfUsers(b.USER_ID),
                                   STATUS = b.ACTIVE == "Y" ? "YES" : "NO",

                               };
            allGridView.DataSource = branchesites.ToList();
            allGridView.DataBind();

            if (allGridView.Rows.Count > 0)
                allGridView.HeaderRow.TableSection = TableRowSection.TableHeader;
        }

        private void BindCashierFreeOpen()
        {

            DataSet1TableAdapters.USER_OPEN_FILETableAdapter da = new DataSet1TableAdapters.USER_OPEN_FILETableAdapter();
            DataSet1TableAdapters.QueriesTableAdapter Emp = new DataSet1TableAdapters.QueriesTableAdapter();

            var branchesites = from b in da.GetAllFreeOP().ToList()
                               select new
                               {
                                   ID = b.USER_ID,
                                   devices_name = Emp.GetNameOfUsers(b.USER_ID),
                                   STATUS = b.ACTIVE == "Y" ? "YES" : "NO",

                               };
            GridView1.DataSource = branchesites.ToList();
            GridView1.DataBind();

            if (GridView1.Rows.Count > 0)
                GridView1.HeaderRow.TableSection = TableRowSection.TableHeader;
        }

        private void BindRemovDraftSanad()
        {

            DataSet1TableAdapters.SANAD_USERSTableAdapter da = new DataSet1TableAdapters.SANAD_USERSTableAdapter();
            DataSet1TableAdapters.QueriesTableAdapter Emp = new DataSet1TableAdapters.QueriesTableAdapter();

            var branchesites = from b in da.GetAllSanad().ToList()
                               select new
                               {
                                   ID = b.USER_ID,
                                   devices_name = Emp.GetNameOfUsers(b.USER_ID),
                                   STATUS = b.ACTIVE == "Y" ? "YES" : "NO",

                               };
            GridView2.DataSource = branchesites.ToList();
            GridView2.DataBind();

            if (GridView2.Rows.Count > 0)
                GridView2.HeaderRow.TableSection = TableRowSection.TableHeader;
        }



        private void BindCashierFreeBills()
        {

            DataSet1TableAdapters.FREE_BILL_USERSTableAdapter da = new DataSet1TableAdapters.FREE_BILL_USERSTableAdapter();
            DataSet1TableAdapters.QueriesTableAdapter Emp = new DataSet1TableAdapters.QueriesTableAdapter();

            var branchesites = from b in da.GetAllUserFreeBill().ToList()
                               select new
                               {
                                   ID = b.USER_ID,
                                   devices_name = Emp.GetNameOfUsers(b.USER_ID),
                                   STATUS = b.ACTIVE == "Y" ? "YES" : "NO",

                               };
            GridView3.DataSource = branchesites.ToList();
            GridView3.DataBind();

            if (GridView3.Rows.Count > 0)
                GridView3.HeaderRow.TableSection = TableRowSection.TableHeader;
        }

        private void BindTransferPatient()
        {

            DataSet1TableAdapters.TRANSFER_USERSTableAdapter da = new DataSet1TableAdapters.TRANSFER_USERSTableAdapter();
            DataSet1TableAdapters.QueriesTableAdapter Emp = new DataSet1TableAdapters.QueriesTableAdapter();

            var branchesites = from b in da.GetAllUserTransP().ToList()
                               select new
                               {
                                   ID = b.USER_ID,
                                   devices_name = Emp.GetNameOfUsers(b.USER_ID),
                                   STATUS = b.ACTIVE == "Y" ? "YES" : "NO",

                               };
            GridView4.DataSource = branchesites.ToList();
            GridView4.DataBind();

            if (GridView4.Rows.Count > 0)
                GridView4.HeaderRow.TableSection = TableRowSection.TableHeader;
        }

        private void BindRemoveCheck()
        {

            DataSet1TableAdapters.CH_LATER_USERSTableAdapter da = new DataSet1TableAdapters.CH_LATER_USERSTableAdapter();
            DataSet1TableAdapters.QueriesTableAdapter Emp = new DataSet1TableAdapters.QueriesTableAdapter();

            var branchesites = from b in da.GetAllUserCheck().ToList()
                               select new
                               {
                                   ID = b.USER_ID,
                                   devices_name = Emp.GetNameOfUsers(b.USER_ID),
                                   STATUS = b.ACTIVE == "Y" ? "YES" : "NO",

                               };
            GridView5.DataSource = branchesites.ToList();
            GridView5.DataBind();

            if (GridView5.Rows.Count > 0)
                GridView5.HeaderRow.TableSection = TableRowSection.TableHeader;
        }



        protected void CashierDiscountDelete_Click(object sender, EventArgs e)
        {
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            try
            {
                conn.Open();

                string id = ((LinkButton)sender).CommandArgument;
                OracleCommand Delete = new OracleCommand("DELETE FROM USER_DISCOUNT WHERE  USER_ID = '" + id + "' ");
                Delete.Connection = conn;
                Delete.CommandType = CommandType.Text;
                Delete.ExecuteNonQuery();

                int rowsAffected = Delete.ExecuteNonQuery();
                if (rowsAffected == 0)
                {

                    Response.Write("<script>alert('Item Deleted Successfuly');</script>");
                    BindCashierDiscount();
                }

            }
            catch (System.Data.ConstraintException ex)
            {
                Console.WriteLine("Exception of type {0} occurred.", ex.GetType());
            }
            Session.ToString();
            conn.Close();
        }

        protected void CashierFreeOpenDelete_Click(object sender, EventArgs e)
        {
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            try
            {
                conn.Open();

                string id = ((LinkButton)sender).CommandArgument;
                OracleCommand Delete = new OracleCommand("DELETE FROM USER_OPEN_FILE WHERE  USER_ID = '" + id + "' ");
                Delete.Connection = conn;
                Delete.CommandType = CommandType.Text;
                Delete.ExecuteNonQuery();

                int rowsAffected = Delete.ExecuteNonQuery();
                if (rowsAffected == 0)
                {

                    Response.Write("<script>alert('Item Deleted Successfuly');</script>");
                    BindCashierFreeOpen();
                }

            }
            catch (System.Data.ConstraintException ex)
            {
                Console.WriteLine("Exception of type {0} occurred.", ex.GetType());
            }
            Session.ToString();
            conn.Close();
        }

        protected void RemovDraftSanadDelete_Click(object sender, EventArgs e)
        {
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            try
            {
                conn.Open();

                string id = ((LinkButton)sender).CommandArgument;
                OracleCommand Delete = new OracleCommand("DELETE FROM SANAD_USERS WHERE  USER_ID = '" + id + "' ");
                Delete.Connection = conn;
                Delete.CommandType = CommandType.Text;
                Delete.ExecuteNonQuery();

                int rowsAffected = Delete.ExecuteNonQuery();
                if (rowsAffected == 0)
                {

                    Response.Write("<script>alert('Item Deleted Successfuly');</script>");
                    BindRemovDraftSanad();
                }

            }
            catch (System.Data.ConstraintException ex)
            {
                Console.WriteLine("Exception of type {0} occurred.", ex.GetType());
            }
            Session.ToString();
            conn.Close();
        }

        protected void CashierFreeBillsDelete_Click(object sender, EventArgs e)
        {
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            try
            {
                conn.Open();

                string id = ((LinkButton)sender).CommandArgument;
                OracleCommand Delete = new OracleCommand("DELETE FROM FREE_BILL_USERS WHERE  USER_ID = '" + id + "' ");
                Delete.Connection = conn;
                Delete.CommandType = CommandType.Text;
                Delete.ExecuteNonQuery();

                int rowsAffected = Delete.ExecuteNonQuery();
                if (rowsAffected == 0)
                {

                    Response.Write("<script>alert('Item Deleted Successfuly');</script>");
                    BindCashierFreeBills();
                }

            }
            catch (System.Data.ConstraintException ex)
            {
                Console.WriteLine("Exception of type {0} occurred.", ex.GetType());
            }
            Session.ToString();
            conn.Close();
        }

        protected void TransferPatientDelete_Click(object sender, EventArgs e)
        {
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            try
            {
                conn.Open();

                string id = ((LinkButton)sender).CommandArgument;
                OracleCommand Delete = new OracleCommand("DELETE FROM TRANSFER_USERS WHERE  USER_ID = '" + id + "' ");
                Delete.Connection = conn;
                Delete.CommandType = CommandType.Text;
                Delete.ExecuteNonQuery();

                int rowsAffected = Delete.ExecuteNonQuery();
                if (rowsAffected == 0)
                {

                    Response.Write("<script>alert('Item Deleted Successfuly');</script>");
                    BindTransferPatient();
                }

            }
            catch (System.Data.ConstraintException ex)
            {
                Console.WriteLine("Exception of type {0} occurred.", ex.GetType());
            }
            Session.ToString();
            conn.Close();
        }

        protected void RemoveCheckDelete_Click(object sender, EventArgs e)
        {
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            try
            {
                conn.Open();

                string id = ((LinkButton)sender).CommandArgument;
                OracleCommand Delete = new OracleCommand("DELETE FROM CH_LATER_USERS WHERE  USER_ID = '" + id + "' ");
                Delete.Connection = conn;
                Delete.CommandType = CommandType.Text;
                Delete.ExecuteNonQuery();

                int rowsAffected = Delete.ExecuteNonQuery();
                if (rowsAffected == 0)
                {

                    Response.Write("<script>alert('Item Deleted Successfuly');</script>");
                    BindRemoveCheck();
                }

            }
            catch (System.Data.ConstraintException ex)
            {
                Console.WriteLine("Exception of type {0} occurred.", ex.GetType());
            }
            Session.ToString();
            conn.Close();
        }



        protected void SaveCashierDiscount_Click(object sender, EventArgs e)
        {
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;
            conn.Open();
            OracleCommand INSERTVisit = new OracleCommand("INSERT INTO USER_DISCOUNT (USER_ID,ACTIVE) VALUES ('"+ DropCashierDiscount.SelectedValue + "','Y')");

            INSERTVisit.Connection = conn;
            INSERTVisit.CommandType = CommandType.Text;
            INSERTVisit.ExecuteNonQuery();
            Response.Write("<script>alert('Data Successfuly');</script>");
            BindCashierDiscount();
        }

        protected void SaveCashierFreeOpen_Click(object sender, EventArgs e)
        {
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;
            conn.Open();
            OracleCommand INSERTVisit = new OracleCommand("INSERT INTO USER_OPEN_FILE (USER_ID,ACTIVE) VALUES ('" + DropCashierFreeOpen.SelectedValue + "','Y')");

            INSERTVisit.Connection = conn;
            INSERTVisit.CommandType = CommandType.Text;
            INSERTVisit.ExecuteNonQuery();
            Response.Write("<script>alert('Data Successfuly');</script>");
            BindCashierFreeOpen();
        }

        protected void SaveRemovDraftSanad_Click(object sender, EventArgs e)
        {
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;
            conn.Open();
            OracleCommand INSERTVisit = new OracleCommand("INSERT INTO SANAD_USERS (USER_ID,ACTIVE) VALUES ('" + DropRemovDraftSanad.SelectedValue + "','Y')");

            INSERTVisit.Connection = conn;
            INSERTVisit.CommandType = CommandType.Text;
            INSERTVisit.ExecuteNonQuery();
            Response.Write("<script>alert('Data Successfuly');</script>");
            BindRemovDraftSanad();
        }

        protected void SaveCashierFreeBills_Click(object sender, EventArgs e)
        {
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;
            conn.Open();
            OracleCommand INSERTVisit = new OracleCommand("INSERT INTO FREE_BILL_USERS (USER_ID,ACTIVE) VALUES ('" + DropCashierFreeBills.SelectedValue + "','Y')");

            INSERTVisit.Connection = conn;
            INSERTVisit.CommandType = CommandType.Text;
            INSERTVisit.ExecuteNonQuery();
            Response.Write("<script>alert('Data Successfuly');</script>");
            BindCashierFreeBills();
        }

        protected void SaveTransferPatient_Click(object sender, EventArgs e)
        {
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;
            conn.Open();
            OracleCommand INSERTVisit = new OracleCommand("INSERT INTO TRANSFER_USERS (USER_ID,ACTIVE) VALUES ('" + DropTransferPatient.SelectedValue + "','Y')");

            INSERTVisit.Connection = conn;
            INSERTVisit.CommandType = CommandType.Text;
            INSERTVisit.ExecuteNonQuery();
            Response.Write("<script>alert('Data Successfuly');</script>");
            BindTransferPatient();
        }

        protected void SaveRemoveCheck_Click(object sender, EventArgs e)
        {
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;
            conn.Open();
            OracleCommand INSERTVisit = new OracleCommand("INSERT INTO CH_LATER_USERS (USER_ID,ACTIVE) VALUES ('" + DropRemoveCheck.SelectedValue + "','Y')");

            INSERTVisit.Connection = conn;
            INSERTVisit.CommandType = CommandType.Text;
            INSERTVisit.ExecuteNonQuery();
            Response.Write("<script>alert('Data Successfuly');</script>");
            BindRemoveCheck();
        }


    }
}