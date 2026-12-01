using Oracle.ManagedDataAccess.Client;
using System;
using System.Configuration;
using System.Data;
using System.Web;

namespace NEWDMS.Admin.Security
{
    public partial class Profile : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            var g_IsLoggedIn = Session["Uname"] == null ? false : true;

            if (!g_IsLoggedIn)
            {
                Response.Redirect("/Login.aspx");
            }
            if (!IsPostBack)
            {

                txtusername.Text = HttpContext.Current.Session["Uname"].ToString();
            }
        }

        protected void SaveNationalities_Click(object sender, EventArgs e)
        {
            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            try
            {

                conn.Open();
                OracleCommand UPDATE = new OracleCommand("UPDATE USER_NAMES  SET  PASSWORD = '" + txtpassword.Text.ToLower() + "'  WHERE USER_ID = '" + txtusername.Text + "'  ", conn);
                UPDATE.Connection = conn;
                UPDATE.CommandType = CommandType.Text;
                UPDATE.ExecuteNonQuery();
                WebHelper.ShowMSG(this, "تم الحفظ بنجاح", "Data Saved Successfully", 1);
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