using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.Odbc;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace NEWDMS.Admin.Security
{
    public partial class AuthorityPage : System.Web.UI.Page
    {
        ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
        protected void Page_Load(object sender, EventArgs e)
        {
            int flag = int.Parse(Request.QueryString["flag"]);
            if (flag == 1)
            {
                int uid = int.Parse(Request.QueryString["G_U_id"]);
                DataSet1TableAdapters.USER_NAMESTableAdapter ds = new DataSet1TableAdapters.USER_NAMESTableAdapter();
                var s = ds.GetAllUsers().Where(a => a.ID == uid).SingleOrDefault();

                if (s != null)
                    parName.InnerText = "Editing User Priviliges: " + s.USER_ID;
            }
            else
            {
                int uid = int.Parse(Request.QueryString["G_U_id"]);

                DataSet1TableAdapters.U_GROUPSTableAdapter ds = new DataSet1TableAdapters.U_GROUPSTableAdapter();
                var s = ds.GetSec_Group().Where(a => a.GROUP_ID == uid).SingleOrDefault();
                if (s != null)
                    parName.InnerText = "Editing Group Priviliges: " + s.GROUP_NAME;
            }

            if (!IsPostBack)
            {
                Bind();
            }
            if (allGridView.Rows.Count > 0)
                allGridView.HeaderRow.TableSection = TableRowSection.TableHeader;
        }


        private void Bind()
        {

            DataSet1TableAdapters.SEC_USERS_PERMISSIONTableAdapter ds = new DataSet1TableAdapters.SEC_USERS_PERMISSIONTableAdapter();
            DataSet1TableAdapters.SEC_SCREENSTableAdapter Scre = new DataSet1TableAdapters.SEC_SCREENSTableAdapter();

            var item = ds.GetSEC_USERS_PERMISSION().Where(r=> r.USER_ID == int.Parse(Request.QueryString["G_U_id"])).Select(p => new
            {
               
                screen_id = p.SCREEN_ID,
                screennameen = Scre.Getscreens().Where(a=> a.ID == p.SCREEN_ID).FirstOrDefault().NAME_EN,
                CheckBox1 = p.F1 == 1 ? true : false,
                CheckBox2 = p.F2 == 1 ? true : false,
                CheckBox3 = p.F3 == 1 ? true : false,
                CheckBox4 = p.F4 == 1 ? true : false,
                CheckBox5 = p.F5 == 1 ? true : false,

            }).OrderBy(d => d.screen_id);

            allGridView.DataSource = item.ToList();
            allGridView.DataBind();

            if (allGridView.Rows.Count > 0)
                allGridView.HeaderRow.TableSection = TableRowSection.TableHeader;
        }




        protected void SaveSec_Click(object sender, EventArgs e)
        {
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            try
            {

                conn.Open();
                foreach (GridViewRow gvRow in allGridView.Rows)
                {

                    TextBox txtNewPrice = gvRow.Cells[0].FindControl("ID") as TextBox;
                    CheckBox ck1 = gvRow.Cells[1].FindControl("CheckBox1") as CheckBox;
                    CheckBox ck2 = gvRow.Cells[2].FindControl("CheckBox2") as CheckBox;
                    CheckBox ck3 = gvRow.Cells[3].FindControl("CheckBox3") as CheckBox;
                    CheckBox ck4 = gvRow.Cells[4].FindControl("CheckBox4") as CheckBox;
                    CheckBox ck5 = gvRow.Cells[5].FindControl("CheckBox5") as CheckBox;

                    OracleCommand INSERT = new OracleCommand("UPDATE SEC_USERS_PERMISSION SET F1='"
                        + (ck1.Checked ? 1 : 0) + "',F2='"
                        + (ck2.Checked ? 1 : 0) + "',F3='"
                        + (ck3.Checked ? 1 : 0) + "',F4='"
                        + (ck4.Checked ? 1 : 0) + "',F5 ='"
                        + (ck5.Checked ? 1 : 0) + "' where USER_ID = '" + int.Parse(Request.QueryString["G_U_id"]) + "' AND SCREEN_ID = '" + int.Parse(txtNewPrice.Text) + "'  ");


                    INSERT.Connection = conn;
                    INSERT.CommandType = CommandType.Text;
                    INSERT.ExecuteNonQuery();
                    WebHelper.ShowMSG(this, "تم الحفظ بنجاح", "Data Successfully", 1);
                }


            }
            catch (Exception ex)
            {
                WebHelper.ShowMSG(this, "sssssss", "sssssss", 2);
            }
            finally
            {
                conn.Close();
            }



        }



    }
}