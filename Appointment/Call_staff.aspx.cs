using System;
using System.Linq;
using System.Web.Services;

namespace NEWDMS.Appointment
{
    public partial class Call_staff : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            this.Title = "Call Staff";
        }



        [WebMethod(true)]
        public static dynamic CallNurse(string branchID)
        {
            DataSet1TableAdapters.CALL_STAFFTableAdapter da = new DataSet1TableAdapters.CALL_STAFFTableAdapter();

            var CallStaffNurse = da.GetCallStaff().Where(a => a.GROUP_NAME == "NURSE" && a.BRANCH == branchID).Select(p => new
            {
                Name = p.CALL_NAME,
                FILENAME = p.FILE_NAME,

            });
            return CallStaffNurse;
        }


        [WebMethod(true)]
        public static dynamic CalldenralDoc(string branchID)
        {
            DataSet1TableAdapters.CALL_STAFFTableAdapter da = new DataSet1TableAdapters.CALL_STAFFTableAdapter();

            var CallStaffDoc = da.GetCallStaff().Where(a => a.GROUP_NAME == "DENTIST" && a.BRANCH == branchID).Select(p => new
            {
                Name = p.CALL_NAME,
                FILENAME = p.FILE_NAME,

            });
            return CallStaffDoc;
        }

        [WebMethod(true)]
        public static dynamic Callreception(string branchID)
        {
            DataSet1TableAdapters.CALL_STAFFTableAdapter da = new DataSet1TableAdapters.CALL_STAFFTableAdapter();

            var CallStaffreception = da.GetCallStaff().Where(a => a.GROUP_NAME == "RECEPTION" && a.BRANCH == branchID).Select(p => new
            {
                Name = p.CALL_NAME,
                FILENAME = p.FILE_NAME,

            });
            return CallStaffreception;
        }

        [WebMethod(true)]
        public static dynamic Callcleaner(string branchID)
        {
            DataSet1TableAdapters.CALL_STAFFTableAdapter da = new DataSet1TableAdapters.CALL_STAFFTableAdapter();

            var CallStaffreception = da.GetCallStaff().Where(a => a.GROUP_NAME == "CLEANER" && a.BRANCH == branchID).Select(p => new
            {
                Name = p.CALL_NAME,
                FILENAME = p.FILE_NAME,

            });
            return CallStaffreception;
        }

    }
}