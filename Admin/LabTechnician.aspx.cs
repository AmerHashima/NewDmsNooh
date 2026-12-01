using Oracle.ManagedDataAccess.Client;
using System;
using System.Configuration;
using System.Data;
using System.IO;
using System.Linq;
using System.Web.UI.WebControls;

namespace NEWDMS.Admin
{
    public partial class LabTechnician : System.Web.UI.Page
    {
        ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Bind();
            }
        }

        protected void SaveTechnician_Click(object sender, EventArgs e)
        {

            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;
            try
            {



                conn.Open();

                string txtTechnician_strname = Path.GetFileName(Guid.NewGuid() + "_" + txtTechnician_img.FileName.ToString());
                string fileExtension1 = Path.GetExtension(txtTechnician_strname);
                if (txtTechnician_strname != string.Empty)
                    txtTechnician_img.PostedFile.SaveAs(Server.MapPath("../PhotoLabTechnician/") + txtTechnician_strname);

                if (HDDID.Value == string.Empty)
                {

                   
                    OracleCommand INSERTVisit = new OracleCommand("INSERT INTO LABTECHNICIAN (TECHNICIANNAME,TECHNICIANIMG) VALUES ('"
                        + txtTechnicianName.Text + "','" + txtTechnician_strname + "')");

                    INSERTVisit.Connection = conn;
                    INSERTVisit.CommandType = CommandType.Text;
                    INSERTVisit.ExecuteNonQuery();
                    Response.Write("<script>alert('Data Successfuly');</script>");
                }
                else
                {
                    OracleCommand UpdateBranch = new OracleCommand("UPDATE LABTECHNICIAN SET TECHNICIANNAME = '" + txtTechnicianName.Text + "' WHERE ID = '" + HDDID.Value + "'  ", conn);
                    UpdateBranch.Connection = conn;
                    UpdateBranch.CommandType = CommandType.Text;
                    UpdateBranch.ExecuteNonQuery();
                    Response.Write("<script>alert('Update Data Successfuly');</script>");

                }

                Bind();
                Clear();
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


        private void Bind()
        {

            DataSet1TableAdapters.LABTECHNICIANTableAdapter da = new DataSet1TableAdapters.LABTECHNICIANTableAdapter();

            var branchesites = from b in da.GetLapTech().ToList()
                               select new
                               {
                                   ID = b.ID,
                                   name_en = b.TECHNICIANNAME,
                                   Photo  = "../PhotoLabTechnician/" + b.TECHNICIANIMG,
                                  
                               };
            allGridView.DataSource = branchesites.ToList();
            allGridView.DataBind();

            if (allGridView.Rows.Count > 0)
                allGridView.HeaderRow.TableSection = TableRowSection.TableHeader;
        }



        protected void LinkButtonEdit_Click(object sender, EventArgs e)
        {
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;
            conn.Open();

            try
            {

                string id = ((LinkButton)sender).CommandArgument;
                DataSet ds = new DataSet();
                OracleDataAdapter da = new OracleDataAdapter("SELECT * FROM LABTECHNICIAN  WHERE  ID = '" + int.Parse(id) + "' ", conn);
                da.Fill(ds);

               
                string nameen = ds.Tables[0].Rows[0]["TECHNICIANNAME"].ToString();
                
                txtTechnicianName.Text = nameen;
                HDDID.Value = id;

                if (allGridView.Rows.Count > 0)
                    allGridView.HeaderRow.TableSection = TableRowSection.TableHeader;
            }
            catch (System.Data.ConstraintException ex)
            {
                Console.WriteLine("Exception of type {0} occurred.", ex.GetType());
            }

            conn.Close();

        }


        protected void LinkButtonDelete_Click(object sender, EventArgs e)
        {
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            try
            {
                conn.Open();

                string id = ((LinkButton)sender).CommandArgument;
                OracleCommand Delete = new OracleCommand("DELETE FROM LABTECHNICIAN WHERE  ID = '" + int.Parse(id) + "' ");
                Delete.Connection = conn;
                Delete.CommandType = CommandType.Text;
                Delete.ExecuteNonQuery();

                int rowsAffected = Delete.ExecuteNonQuery();
                if (rowsAffected == 0)
                {

                    Response.Write("<script>alert('Item Deleted Successfuly');</script>");
                    Bind();
                }

            }
            catch (System.Data.ConstraintException ex)
            {
                Console.WriteLine("Exception of type {0} occurred.", ex.GetType());
            }
            Session.ToString();
            conn.Close();


        }


        private void Clear()
        {

            txtTechnicianName.Text = "";
            HDDID.Value = "";
        }

        protected void BtnNew_Click(object sender, EventArgs e)
        {
            HDDID.Value = "";
            Clear();
            if (allGridView.Rows.Count > 0)
                allGridView.HeaderRow.TableSection = TableRowSection.TableHeader;
        }
    }
}