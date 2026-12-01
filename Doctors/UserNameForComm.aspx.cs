using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace NEWDMS.Doctors
{
    public partial class UserNameForComm : System.Web.UI.Page
    {
        DataSet1TableAdapters.QueriesTableAdapter da = new DataSet1TableAdapters.QueriesTableAdapter();
        protected void Page_Load(object sender, EventArgs e)
        {

        }


        protected void loginButton_Click(object sender, EventArgs e)
        {
            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;


            var SecUSer = da.Check_Login(usernameTextBox.Text, passwordTextBox.Text.ToLower());

            if (SecUSer == null)
            {
                Response.Write("<script>alert('Mybe Have Wrong Username OR Password');</script>");
                usernameTextBox.Text = "";
                return;
            }
            else
            {

                ScriptManager.RegisterStartupScript(this, typeof(string), "OPEN_WINDOW", "var Mleft = (screen.width/2)-(760/2);var Mtop = (screen.height/2)-(700/2);window.open( 'CommissionForEveryDr.aspx', null, 'height=350,width=1500,status=yes,toolbar=no,scrollbars=yes,menubar=no,location=no,top=\'+Mtop+\', left=\'+Mleft+\'' );", true);


            }


        }

    }
}