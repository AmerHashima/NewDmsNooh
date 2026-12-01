using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace NEWDMS.Admin.Security
{
    public partial class GroupsPage : System.Web.UI.Page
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
                BindddlGroups();
                BindDesign();
                Bindusergroup();

            }

        }

        protected void BtnNew_Click(object sender, EventArgs e)
        {

        }

        protected void LinkButtonView_Click(object sender, EventArgs e)
        {

        }

        protected void LinkButtonEdit_Click(object sender, EventArgs e)
        {

        }

        protected void LinkButtonDelete_Click(object sender, EventArgs e)
        {

        }

        protected void Button2_Click(object sender, EventArgs e)
        {

        }

        protected void Save_Click_userGroup_Click(object sender, EventArgs e)
        {

            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;
            try
            {

                conn.Open();

                OracleCommand INSERTVisit = new OracleCommand("INSERT INTO SEC_USER_GROUP (GROUP_ID,USER_ID) VALUES ('"
                    + ddlGroups.SelectedValue + "','" + DropEmp.SelectedValue + "')");

                INSERTVisit.Connection = conn;
                INSERTVisit.CommandType = CommandType.Text;
                INSERTVisit.ExecuteNonQuery();
                Response.Write("<script>alert('Data Successfuly');</script>");

                Bindusergroup();
             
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

        protected void LinkDelete_Click_userGroup_Click(object sender, EventArgs e)
        {
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            try
            {
                conn.Open();

                string id = ((LinkButton)sender).CommandArgument;
                OracleCommand Delete = new OracleCommand("DELETE FROM SEC_USER_GROUP WHERE  ID = '" + int.Parse(id) + "' ");
                Delete.Connection = conn;
                Delete.CommandType = CommandType.Text;
                Delete.ExecuteNonQuery();

                int rowsAffected = Delete.ExecuteNonQuery();
                if (rowsAffected == 0)
                {

                    Response.Write("<script>alert('Item Deleted Successfuly');</script>");
                    Bindusergroup();
                }

            }
            catch (System.Data.ConstraintException ex)
            {
                Console.WriteLine("Exception of type {0} occurred.", ex.GetType());
            }
            Session.ToString();
            conn.Close();
        }


        private void Bind()
        {

            DataSet1TableAdapters.U_GROUPSTableAdapter da = new DataSet1TableAdapters.U_GROUPSTableAdapter();
            var branchesites = from b in da.GetSec_Group().ToList()
                               select new
                               {
                                   ID = b.GROUP_ID,
                                   name_en = b.GROUP_NAME,
                               };
            allGridView.DataSource = branchesites.ToList();
            allGridView.DataBind();

            if (allGridView.Rows.Count > 0)
                allGridView.HeaderRow.TableSection = TableRowSection.TableHeader;
        }




        private void Bindusergroup()
        {

            DataSet1TableAdapters.USERS_GROUPSTableAdapter da = new DataSet1TableAdapters.USERS_GROUPSTableAdapter();
            DataSet1TableAdapters.U_GROUPSTableAdapter grop = new DataSet1TableAdapters.U_GROUPSTableAdapter();
            DataSet1TableAdapters.USER_NAMESTableAdapter US = new DataSet1TableAdapters.USER_NAMESTableAdapter();
            var branchesites = from b in da.Getusergroup().ToList()
                               select new
                               {
                                   ID = b.GROUP_ID,
                                   username = b.USER_ID,
                                   User = US.GetAllUsers().Where(a=> a.USER_ID == b.USER_ID).FirstOrDefault().USER_ID,
                                  groupName = grop.GetSec_Group().Where(a=> a.GROUP_ID == b.GROUP_ID).FirstOrDefault().GROUP_NAME ,
                               };
        GridView1.DataSource = branchesites.ToList();
            GridView1.DataBind();

            if (GridView1.Rows.Count > 0)
                GridView1.HeaderRow.TableSection = TableRowSection.TableHeader;
        } 


        private void BindddlGroups()
        {
            DataSet1TableAdapters.U_GROUPSTableAdapter da = new DataSet1TableAdapters.U_GROUPSTableAdapter();


            ddlGroups.DataSource = da.GetSec_Group();
            ddlGroups.DataTextField = "GROUP_NAME";
            ddlGroups.DataValueField = "Group_ID";
            ddlGroups.DataBind();
            ddlGroups.Items.Insert(0, new ListItem("", ""));

        }


        private void BindDesign()
        {
            DataSet1TableAdapters.DESIGTableAdapter da = new DataSet1TableAdapters.DESIGTableAdapter();

            DropDESIG.DataSource = da.GetDesign();
            DropDESIG.DataTextField = "DESIG_DESC";
            DropDESIG.DataValueField = "DESIG_ID";
            DropDESIG.DataBind();
            DropDESIG.Items.Insert(0, new ListItem("", ""));
        }


        private void BindEmp()
        {
            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_GetAllEmployeesByDESIG"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("DropDESIG", OracleDbType.Varchar2).Value = DropDESIG.SelectedValue;
            cmd.Parameters.Add("CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);

            DropEmp.DataSource = ds;
            DropEmp.DataTextField = "EMP_NAME";
            DropEmp.DataValueField = "EMP_ID";
            DropEmp.DataBind();
            DropEmp.Items.Insert(0, new ListItem("", ""));
        }

        protected void dropChangeEmpDis_SelectedIndexChanged(object sender, EventArgs e)
        {
            BindEmp();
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

                    OracleCommand INSERTVisit = new OracleCommand("INSERT INTO SEC_GROUP (GROUP_NAME) VALUES ('"
                        + txtusername.Text + "')");

                    INSERTVisit.Connection = conn;
                    INSERTVisit.CommandType = CommandType.Text;
                    INSERTVisit.ExecuteNonQuery();
                    Response.Write("<script>alert('Data Successfuly');</script>");
                }
                else
                {
                    OracleCommand UpdateBranch = new OracleCommand("UPDATE SEC_GROUP SET GROUP_NAME = '" + txtusername.Text + "' WHERE ID = '" + HDDID.Value + "'  ", conn);
                    UpdateBranch.Connection = conn;
                    UpdateBranch.CommandType = CommandType.Text;
                    UpdateBranch.ExecuteNonQuery();
                    Response.Write("<script>alert('Update Data Successfuly');</script>");

                }

                Bind();
                //  Clear();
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

       
    }
}