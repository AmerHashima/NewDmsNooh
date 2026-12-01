using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace NEWDMS.Appointment
{
    public partial class getData : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }



        protected void SaveMajorities_Click(object sender, EventArgs e)
        {
            //List<USBDeviceInfo> devices = new List<USBDeviceInfo>();

            //ManagementObjectCollection collection;
            //using (var searcher = new ManagementObjectSearcher(@"Select * FROM Win32_PnPEntity where Description Like ""%Smart%card%"""))
            //    collection = searcher.Get();
            //string Device_ID = "";

            //foreach (var device in collection)
            //{
            //    devices.Add(new USBDeviceInfo(
            //    (string)device.GetPropertyValue("DeviceID"),
            //    (string)device.GetPropertyValue("PNPDeviceID"),
            //     (string)device.GetPropertyValue("Name"),
            //    (string)device.GetPropertyValue("Description"),
            //    (string)device.GetPropertyValue("Status")));


            //    Device_ID = (string)device.GetPropertyValue("DeviceID");

            //}

            //collection.Dispose();
            //return devices;
        }
    }
}