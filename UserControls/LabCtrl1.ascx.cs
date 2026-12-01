using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace NEWDMS.UserControls
{
    public partial class LabCtrl1 : System.Web.UI.UserControl
    {

        protected void Page_Load(object sender, EventArgs e)
        {

            if (!IsPostBack)
            {
                DataSet1TableAdapters.LAB_OPERATIONTableAdapter da = new DataSet1TableAdapters.LAB_OPERATIONTableAdapter();

                allGridView.DataSource = da.GetAllLAb_opration().Where(a => a.ACTIVE == "Y");
                allGridView.DataBind();
            }
            if (allGridView.Rows.Count > 0)
                allGridView.HeaderRow.TableSection = TableRowSection.TableHeader;
        }
    }

    }
