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
    public partial class AddScreens : System.Web.UI.Page
    {

        ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
        DataSet1TableAdapters.QueriesTableAdapter Qu = new DataSet1TableAdapters.QueriesTableAdapter();

        protected void Page_Load(object sender, EventArgs e)
        {
            var g_IsLoggedIn = Session["Uname"] == null ? false : true;

            if (!g_IsLoggedIn)
            {
                Response.Redirect("/Login.aspx", true);
            }

            if (!Page.IsPostBack)
            {
                ID.Text = Qu.GetMaxScreensID().ToString();
                Bind();
            }

        }






        private void Bind()
        {
            DataSet1TableAdapters.SEC_SCREENSTableAdapter ds = new DataSet1TableAdapters.SEC_SCREENSTableAdapter();
           
            var result = ds.Getscreens().ToList().Select(p => new
            {
                
                ID = p.ID,
                ScreenName = p.NAME_EN

            });

            allGridView.DataSource = result;
            allGridView.DataBind();
            if (allGridView.Rows.Count > 0)
                allGridView.HeaderRow.TableSection = TableRowSection.TableHeader;
        }


        protected void SaveScreens_Click(object sender, EventArgs e)
        {

            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            try
            {
                conn.Open();

                OracleCommand INSERT = new OracleCommand("INSERT INTO SEC_CURRENT_AUTHORITY (ID,SCREENNAMEEN,F1,F2,F3,F4,F5) VALUES ('"
                        + int.Parse(ID.Text) + "','"
                        + ScreenName.Text + "','"
                        + 0 + "','"
                        + 0 + "','"
                        + 0 + "','"
                        + 0 + "','"
                        + 0 + "')");
                    INSERT.Connection = conn;
                    INSERT.CommandType = CommandType.Text;
                    INSERT.ExecuteNonQuery();
                   


                OracleCommand INSERTs = new OracleCommand("INSERT INTO SEC_SCREENS (ID,NAME_EN) VALUES ('"
                       + int.Parse(ID.Text) + "','"
                       + ScreenName.Text + "')");
                INSERTs.Connection = conn;
                INSERTs.CommandType = CommandType.Text;
                INSERTs.ExecuteNonQuery();
                WebHelper.ShowMSG(this, "تم الحفظ بنجاح", "Data Successfully", 1);



            }
            catch (Exception ex)
            {
                // WebHelper.ShowMSG(this, "sssssss", "sssssss", 2);
            }
            finally
            {
                conn.Close();
            }

        }

        protected void LinkButtonEdit_Click(object sender, EventArgs e)
        {

        }

        protected void LinkButtonDelete_Click(object sender, EventArgs e)
        {

        }
    }
}