using NEWDMS.DataSet1TableAdapters;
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
    public partial class UsersPage : System.Web.UI.Page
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

                BindDesign();
                Bind();
            }
            if (allGridView.Rows.Count > 0)
                allGridView.HeaderRow.TableSection = TableRowSection.TableHeader;

        }


        private void Bind()
        {

            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_GETALLEMPLOYEE"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);



            allGridView.DataSource = ds;
            allGridView.DataBind();
            if (allGridView.Rows.Count > 0)
                allGridView.HeaderRow.TableSection = TableRowSection.TableHeader;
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


        private void BindEmpForEdit()
        {
            DataSet1TableAdapters.EmpTableAdapter da = new DataSet1TableAdapters.EmpTableAdapter();

            DropEmp.DataSource = da.GetAllEmployees();
            DropEmp.DataTextField = "EMP_NAME";
            DropEmp.DataValueField = "EMP_ID";
            DropEmp.DataBind();
          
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
           // DropEmp.Items.Clear();
          //  foreach (DataRow item in ds.Tables[0].Rows)
           // {
            //    DropEmp.Items.Add(new ListItem(item["EMP_ID"].ToString() + "---------------------" + item["EMP_NAME"].ToString() ));

           // }
            DropEmp.DataTextField = "EMP_NAME";
            DropEmp.DataValueField = "EMP_ID";
            DropEmp.DataBind();
            DropEmp.Items.Insert(0, new ListItem("", ""));

        }

        protected void dropChangeEmpDis_SelectedIndexChanged(object sender, EventArgs e)
        {
            BindEmp();
        }


        protected void LinkButtonView_Click(object sender, EventArgs e)
        {
            string id = ((LinkButton)sender).CommandArgument;
            Response.Redirect("AuthorityPage.aspx?flag=1&G_U_id=" + id);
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
                OracleDataAdapter da = new OracleDataAdapter("SELECT * FROM USER_NAMES LEFT JOIN EMPLOYEE ON USER_NAMES.ID = EMPLOYEE.EMP_ID   WHERE  ID = '" + int.Parse(id) + "' ", conn);
                da.Fill(ds);

                BindEmpForEdit();

                string txtusernameID = ds.Tables[0].Rows[0]["USER_ID"].ToString();
                string PDropDESIG = ds.Tables[0].Rows[0]["DESIG_ID"].ToString();
                string PtDropEmp = ds.Tables[0].Rows[0]["ID"].ToString();
                

                txtusername.Text = txtusernameID;
                DropDESIG.SelectedValue = PDropDESIG;
                DropEmp.SelectedValue = PtDropEmp;
               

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
                OracleCommand Delete = new OracleCommand("DELETE FROM USER_NAMES WHERE  ID = '" + int.Parse(id) + "' ");
                Delete.Connection = conn;
                Delete.CommandType = CommandType.Text;
                Delete.ExecuteNonQuery();

                int rowsAffected = Delete.ExecuteNonQuery();
                if (rowsAffected == 0)
                {

                    Response.Write("<script>alert('Item Deleted Successfuly');</script>");
                    Bind();
                    //   Clear();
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
            //    Clear();
            if (allGridView.Rows.Count > 0)
                allGridView.HeaderRow.TableSection = TableRowSection.TableHeader;
        }

        protected void SaveNationalities_Click(object sender, EventArgs e)
        {
            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;


            try
            {

                if (HDDID.Value == string.Empty)
                {

                    conn.Open();
                    OracleCommand INSERTAppt = new OracleCommand("INSERT INTO USER_NAMES (USER_ID,ACTIVE,ID,PASSWORD) VALUES ('" + txtusername.Text + "','1','" + DropEmp.SelectedValue + "','" + txtpassword.Text.ToLower() + "')");
                    INSERTAppt.Connection = conn;
                    INSERTAppt.CommandType = CommandType.Text;
                    INSERTAppt.ExecuteNonQuery();



                    DataSet ds = new DataSet();
                    OracleDataAdapter da = new OracleDataAdapter("SELECT ID FROM SEC_SCREENS ", conn);
                    da.Fill(ds);
                    
                    //SEC_SCREENSTableAdapter da_Screen = new SEC_SCREENSTableAdapter();
                    //DataTable table = da_Screen.Getscreens();
                    foreach (DataRow row in ds.Tables[0].Rows)
                    {
                        var ScreenID = row["ID"].ToString();

                        OracleCommand INSERTAppts = new OracleCommand("INSERT INTO SEC_USERS_PERMISSION  VALUES ('8000','" + ScreenID + "','" + DropEmp.SelectedValue + "','0','0','0','0','0')");
                        INSERTAppts.Connection = conn;
                        INSERTAppts.CommandType = CommandType.Text;
                        INSERTAppts.ExecuteNonQuery();


                    }

                    WebHelper.ShowMSG(this, "تم الحفظ بنجاح", "Data Saved Successfully", 1);

                }
                else
                {
                    conn.Open();
                    OracleCommand UPDATE = new OracleCommand("UPDATE USER_NAMES  SET  PASSWORD = '" + txtpassword.Text.ToLower() + "'  WHERE USER_ID = '" + txtusername.Text + "'  ", conn);
                    UPDATE.Connection = conn;
                    UPDATE.CommandType = CommandType.Text;
                    UPDATE.ExecuteNonQuery();

                    WebHelper.ShowMSG(this, "تم الحفظ بنجاح", "Data Saved Successfully", 1);
                }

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