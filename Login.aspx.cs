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

            var item = ds.GetAllUsers().FirstOrDefault(a => a.USER_ID == uid);
            if (item == null)
            {
                Response.Write("<script>alert('Wrong Username OR Password');</script>");
                usernameTextBox.Text = "";
                passwordTextBox.Text = "";
                return;
            }

            bool passwordIsEmpty = item.IsPASSWORDNull() || string.IsNullOrEmpty(item.PASSWORD);
            if (passwordIsEmpty)
            {
                try
                {
                    conn.Open();
                    using (OracleCommand update = new OracleCommand(
                        "UPDATE USER_NAMES SET PASSWORD = :PASSWORD WHERE USER_ID = :USER_ID", conn))
                    {
                        update.BindByName = true;
                        update.Parameters.Add("PASSWORD", OracleDbType.Varchar2).Value = passstr;
                        update.Parameters.Add("USER_ID", OracleDbType.Varchar2).Value = uid;
                        update.ExecuteNonQuery();
                    }
                }
                finally
                {
                    if (conn.State == ConnectionState.Open)
                        conn.Close();
                }
            }


            var SecUSer = da.Check_Login(uid, passstr);
            if (SecUSer == null)
            {
                Response.Write("<script>alert('Wrong Username OR Password');</script>");
                usernameTextBox.Text = "";
                passwordTextBox.Text = "";
                return;
            }

            DataSet dss = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_GetAllEmployees"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("P_EMP_ID", OracleDbType.Int32).Value = item.ID;
            cmd.Parameters.Add("CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(dss);

            if (dss.Tables.Count == 0 || dss.Tables[0].Rows.Count == 0)
            {
                Response.Write("<script>alert('Employee data was not found for this user');</script>");
                return;
            }

            {

               
           //     if (Session["UserId"] != null)
           //     {
            //        Response.Write("<script>alert('Found Another one login Same Computer');</script>");
            //        return;
            //    }

                Session["UserId"] = item.ID;
                Session["Uname"] = item.USER_ID;
                Session["pass"] = passstr;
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

            if (item == null)
            {
                objEmployee.BranchID = string.Empty;
                objEmployee.BranchName = string.Empty;
                return objEmployee;
            }

            objEmployee.BranchID = Convert.ToString(da.CheckUserBID(item.ID));
            objEmployee.BranchName = Convert.ToString(da.CheckUserBranch(item.ID));

            return objEmployee;

        }
    }
}
