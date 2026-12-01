using Oracle.ManagedDataAccess.Client;
using System;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Web.Services;

namespace NEWDMS
{

    public class Employeess
    {
        public string BranchID;
        public string BranchName;

    }



    public partial class Login : System.Web.UI.Page
    {

        ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
        DataSet1TableAdapters.QueriesTableAdapter da = new DataSet1TableAdapters.QueriesTableAdapter();

        protected void Page_Load(object sender, EventArgs e)
        {

        }


        protected void loginButton_Click(object sender, EventArgs e)
        {
            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;


            DataSet1TableAdapters.USER_NAMESTableAdapter ds = new DataSet1TableAdapters.USER_NAMESTableAdapter();


            string passstr = passwordTextBox.Text.ToLower();
            string uid = usernameTextBox.Text;


            var CheckIfPassEmpty = ds.GetAllUsers().Where(a => a.USER_ID == usernameTextBox.Text).SingleOrDefault().PASSWORD;


            if (CheckIfPassEmpty == string.Empty)
            {
                try
                {

                    conn.Open();
                    OracleCommand UPDATE = new OracleCommand("UPDATE USER_NAMES  SET  PASSWORD = '" + passstr + "'  WHERE USER_ID = '" + uid + "'  ", conn);
                    UPDATE.Connection = conn;
                    UPDATE.CommandType = CommandType.Text;
                    UPDATE.ExecuteNonQuery();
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


            var item = ds.GetAllUsers().Where(a => a.USER_ID == usernameTextBox.Text).FirstOrDefault();

            DataSet dss = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_GetAllEmployees"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("P_EMP_ID", OracleDbType.Int32).Value = item.ID;
            cmd.Parameters.Add("CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(dss);


            var SecUSer = da.Check_Login(usernameTextBox.Text,passwordTextBox.Text.ToLower());

            if (SecUSer == null)
            {
                Response.Write("<script>alert('Mybe Have Wrong Username OR Password');</script>");
                usernameTextBox.Text = "";
                return;
            }
            else
            {

               
           //     if (Session["UserId"] != null)
           //     {
            //        Response.Write("<script>alert('Found Another one login Same Computer');</script>");
            //        return;
            //    }

                Session["UserId"] = item.ID;
                Session["Uname"] = item.USER_ID;
                Session["pass"] = item.PASSWORD;
                Session["UserBranch"] = da.CheckUserBID(item.ID).ToString();
                Session["UserBranchName"] = da.CheckUserBranch(item.ID).ToString();
                Session["ALLBRANCH"] = dss.Tables[0].Rows[0]["ALL_BRANCHES"].ToString();
                Session["DESIGID"] = dss.Tables[0].Rows[0]["DESIG_ID"].ToString();
                Session["NAME_Emp"] = dss.Tables[0].Rows[0]["NAME_EN1"].ToString();
                Session["NAME_EN4"] = dss.Tables[0].Rows[0]["NAME_EN4"].ToString();

                /// Patients Tablet
                if (item.USER_ID == "ST1" || item.USER_ID == "SBT1" || item.USER_ID == "FAHT1" || item.USER_ID == "FAT1" || item.USER_ID == "JAT1") {

                    Response.Redirect("~/Appointment/Patient_Tablet_register.aspx");
                } 
                /// Reception
                else if(Session["DESIGID"].ToString() == "2")
                {
                    Response.Redirect("~/Appointment/Registration.aspx");
                }
                /// Doctors
                else if (Session["DESIGID"].ToString() == "1")
                {
                    Response.Redirect("~/Doctors/DoctorsAppointment.aspx");
                }
                /// Call Center
                else if (Session["DESIGID"].ToString() == "58")
                {
                    Response.Redirect("~/CallCenter/C_Registration.aspx");
                }
                /// Cashier
                else if (Session["DESIGID"].ToString() == "11")
                {
                    Response.Redirect("~/Billing/CashierPage.aspx");
                }
                else
                {
                    Response.Redirect("~/default.aspx");
                }





            }


        }




        [WebMethod(true)]
        public static dynamic GetUserBranch(string username)
        {
            DataSet1TableAdapters.USER_NAMESTableAdapter ds = new DataSet1TableAdapters.USER_NAMESTableAdapter();


            var item = ds.GetAllUsers().Where(a => a.USER_ID == username).FirstOrDefault();
            DataSet1TableAdapters.QueriesTableAdapter da = new DataSet1TableAdapters.QueriesTableAdapter();


            Employeess objEmployee = new Employeess();


            objEmployee.BranchID = da.CheckUserBID(item.ID).ToString();
            objEmployee.BranchName = da.CheckUserBranch(item.ID).ToString();

            return objEmployee;

        }
    }
}