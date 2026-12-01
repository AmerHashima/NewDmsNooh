using Oracle.ManagedDataAccess.Client;
using System;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Web.Services;

namespace NEWDMS.Appointment
{
    public partial class FreeOpenFile : System.Web.UI.Page
    {
        ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
        protected void Page_Load(object sender, EventArgs e)
        {
            this.Title = "Free Open File";
        }




        [WebMethod(true)]
        public static dynamic GetOpenFreeUser(string User)
        {
            DataSet1TableAdapters.USER_OPEN_FILETableAdapter ds = new DataSet1TableAdapters.USER_OPEN_FILETableAdapter();

            var patients = ds.GetAllFreeOP().Where(a => a.USER_ID == User).Any();
            if (patients)
            {
                //
                return "-1";
            }
            else
            {
                return "1";
            }
        }

       
    }
}