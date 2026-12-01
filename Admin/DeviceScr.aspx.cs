using Oracle.ManagedDataAccess.Client;
using System;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Web.UI.WebControls;

namespace NEWDMS.Admin
{
    public partial class DeviceScr : System.Web.UI.Page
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

            if (!IsPostBack)
            {
                BindBleaching();
                BindImplant();
                BindProviding();
                BindBranchID();
                BindBranchID1();
                BindBranchID2();
            }
        }


        private void BindBleaching()
        {

            DataSet1TableAdapters.BLEACHING_DEVICETableAdapter da = new DataSet1TableAdapters.BLEACHING_DEVICETableAdapter();
            DataSet1TableAdapters.BRANCHESTableAdapter Bra = new DataSet1TableAdapters.BRANCHESTableAdapter();

            var branchesites = from b in da.GetGetBleachingDevice().ToList()
                               select new
                               {
                                   ID = b.BL_DEVICE_ID,
                                   devices_name = b.BL_DEVICE_DESC,
                                   BranchID = Bra.GetAllBranche().Where(a=> a.BRANCH_NO == b.BRANCH_NO).FirstOrDefault().BRANCH_NAME ,
                                   Active = b.ACTIVE == "1" ? true : false,
                                   
                               };
            allGridView.DataSource = branchesites.ToList();
            allGridView.DataBind();

            if (allGridView.Rows.Count > 0)
                allGridView.HeaderRow.TableSection = TableRowSection.TableHeader;
        }


        private void BindImplant()
        {

            DataSet1TableAdapters.IMPLANT_DEVICETableAdapter da = new DataSet1TableAdapters.IMPLANT_DEVICETableAdapter();
            DataSet1TableAdapters.BRANCHESTableAdapter Bra = new DataSet1TableAdapters.BRANCHESTableAdapter();

            var branchesites = from b in da.GetImplantDevice().ToList()
                               select new
                               {
                                   ID = b.IM_DEVICE_ID,
                                   devices_name = b.IM_DEVICE_DESC,
                                   BranchID = Bra.GetAllBranche().Where(a => a.BRANCH_NO == b.BRANCH_NO).FirstOrDefault().BRANCH_NAME,
                                   Active = b.ACTIVE == "1" ? true : false,

                               };
            GridView1.DataSource = branchesites.ToList();
            GridView1.DataBind();

            if (GridView1.Rows.Count > 0)
                GridView1.HeaderRow.TableSection = TableRowSection.TableHeader;
        }



        private void BindProviding()
        {

            DataSet1TableAdapters.PROVIDING_DEVICETableAdapter da = new DataSet1TableAdapters.PROVIDING_DEVICETableAdapter();
            DataSet1TableAdapters.BRANCHESTableAdapter Bra = new DataSet1TableAdapters.BRANCHESTableAdapter();

            var branchesites = from b in da.GetPROVIDINGDevice().ToList()
                               select new
                               {
                                   ID = b.PR_DEVICE_ID,
                                   devices_name = b.PR_DEVICE_DESC,
                                   BranchID = Bra.GetAllBranche().Where(a => a.BRANCH_NO == b.BRANCH_NO).FirstOrDefault().BRANCH_NAME,
                                   Active = b.ACTIVE == "1" ? true : false,

                               };
            GridView2.DataSource = branchesites.ToList();
            GridView2.DataBind();

            if (GridView2.Rows.Count > 0)
                GridView2.HeaderRow.TableSection = TableRowSection.TableHeader;
        }


        private void BindBranchID()
        {
            DataSet1TableAdapters.BRANCHESTableAdapter da = new DataSet1TableAdapters.BRANCHESTableAdapter();

            DropBranches.DataSource = da.GetAllBranche().Where(a=> a.REAL_BRANCH == "Y");
            DropBranches.DataTextField = "BRANCH_NAME";
            DropBranches.DataValueField = "BRANCH_NO";
            DropBranches.DataBind();
           
        }

        private void BindBranchID1()
        {
            DataSet1TableAdapters.BRANCHESTableAdapter da = new DataSet1TableAdapters.BRANCHESTableAdapter();

            DropBranches1.DataSource = da.GetAllBranche().Where(a => a.REAL_BRANCH == "Y");
            DropBranches1.DataTextField = "BRANCH_NAME";
            DropBranches1.DataValueField = "BRANCH_NO";
            DropBranches1.DataBind();

        }

        private void BindBranchID2()
        {
            DataSet1TableAdapters.BRANCHESTableAdapter da = new DataSet1TableAdapters.BRANCHESTableAdapter();

            DropBranches2.DataSource = da.GetAllBranche().Where(a => a.REAL_BRANCH == "Y");
            DropBranches2.DataTextField = "BRANCH_NAME";
            DropBranches2.DataValueField = "BRANCH_NO";
            DropBranches2.DataBind();

        }

        protected void SaveDevices_Click(object sender, EventArgs e)
        {
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;
            conn.Open();

            if (txtBleachDeviceName.Text != string.Empty)
            {

                
                var txtID =   Qu.GetMAxBLEACHING_DEVICE();

                OracleCommand INSERTVisit = new OracleCommand("INSERT INTO BLEACHING_DEVICE (BL_DEVICE_ID,BL_DEVICE_DESC,ACTIVE,BRANCH_NO) VALUES ('"
                       + txtID + "','"
                       + txtBleachDeviceName.Text + "','"
                       + (txtActive.Checked ? 1 : 0) + "','"
                       + DropBranches.SelectedValue + "' )");

                INSERTVisit.Connection = conn;
                INSERTVisit.CommandType = CommandType.Text;
                INSERTVisit.ExecuteNonQuery();
                Response.Write("<script>alert('Data Successfuly');</script>");
                BindBleaching();
                Clear();
            }
            else if (txtImplantDevicesName.Text != string.Empty)
            {
                var txtID = Qu.GetMaxIMPLANT_DEVICE();

                OracleCommand INSERTVisit = new OracleCommand("INSERT INTO IMPLANT_DEVICE (IM_DEVICE_ID,IM_DEVICE_DESC,ACTIVE,BRANCH_NO) VALUES ('"
                       + txtID + "','"
                       + txtImplantDevicesName.Text + "','"
                       + (CheckBox1.Checked ? 1 : 0 ) + "','"
                       + DropBranches1.SelectedValue + "' )");

                INSERTVisit.Connection = conn;
                INSERTVisit.CommandType = CommandType.Text;
                INSERTVisit.ExecuteNonQuery();
                Response.Write("<script>alert('Data Successfuly');</script>");
                BindImplant();
                Clear();
            }
            else
            {
                var txtID = Qu.GetMaxPROVIDING_DEVICE();

                OracleCommand INSERTVisit = new OracleCommand("INSERT INTO PROVIDING_DEVICE (PR_DEVICE_ID,PR_DEVICE_DESC,ACTIVE,BRANCH_NO) VALUES ('"
                       + txtID + "','"
                       + txtProvidingDevicesName.Text + "','"
                       + (CheckBox2.Checked ? 1 : 0 ) + "','"
                       + DropBranches2.SelectedValue + "' )");

                INSERTVisit.Connection = conn;
                INSERTVisit.CommandType = CommandType.Text;
                INSERTVisit.ExecuteNonQuery();
                Response.Write("<script>alert('Data Successfuly');</script>");
                BindProviding();
                Clear();
            }

            conn.Close();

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
            OracleDataAdapter da = new OracleDataAdapter("SELECT * FROM BLEACHING_DEVICE  WHERE  BL_DEVICE_ID = '" + int.Parse(id) + "' ", conn);
            da.Fill(ds);


                string PtxtBleachDeviceName = ds.Tables[0].Rows[0]["BL_DEVICE_DESC"].ToString();
                string PACTIVE = ds.Tables[0].Rows[0]["ACTIVE"].ToString();
                string pDropBranches = ds.Tables[0].Rows[0]["BRANCH_NO"].ToString();



                txtBleachDeviceName.Text = PtxtBleachDeviceName;
                txtActive.Checked  = PACTIVE == "1" ? true : false; ;
                DropBranches.SelectedValue = pDropBranches;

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


        protected void LinkButtonEdit_Click1(object sender, EventArgs e)
        {
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;
            conn.Open();

            try
            {

                string id = ((LinkButton)sender).CommandArgument;

                DataSet ds = new DataSet();
                OracleDataAdapter da = new OracleDataAdapter("SELECT * FROM IMPLANT_DEVICE  WHERE  IM_DEVICE_ID = '" + int.Parse(id) + "' ", conn);
                da.Fill(ds);


                string PtxtImplantDevicesName = ds.Tables[0].Rows[0]["IM_DEVICE_DESC"].ToString();
                string PACTIVE = ds.Tables[0].Rows[0]["ACTIVE"].ToString();
                string pDropBranches1 = ds.Tables[0].Rows[0]["BRANCH_NO"].ToString();



                txtImplantDevicesName.Text = PtxtImplantDevicesName;
                CheckBox1.Checked = PACTIVE == "1" ? true : false; ;
                DropBranches1.SelectedValue = pDropBranches1;

                HiddenNum2.Value = id;

                if (allGridView.Rows.Count > 0)
                    allGridView.HeaderRow.TableSection = TableRowSection.TableHeader;
            }
            catch (System.Data.ConstraintException ex)
            {
                Console.WriteLine("Exception of type {0} occurred.", ex.GetType());
            }

            conn.Close();
        }

        protected void LinkButtonEdit_Click2(object sender, EventArgs e)
        {
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;
            conn.Open();

            try
            {

                string id = ((LinkButton)sender).CommandArgument;

                DataSet ds = new DataSet();
                OracleDataAdapter da = new OracleDataAdapter("SELECT * FROM PROVIDING_DEVICE  WHERE  PR_DEVICE_ID = '" + int.Parse(id) + "' ", conn);
                da.Fill(ds);


                string PtxtProvidingDevicesName = ds.Tables[0].Rows[0]["PR_DEVICE_DESC"].ToString();
                string PACTIVE = ds.Tables[0].Rows[0]["ACTIVE"].ToString();
                string pDropBranches2 = ds.Tables[0].Rows[0]["BRANCH_NO"].ToString();



                txtProvidingDevicesName.Text = PtxtProvidingDevicesName;
                CheckBox2.Checked = PACTIVE == "1" ? true : false; ;
                DropBranches2.SelectedValue = pDropBranches2;

                HiddenNum3.Value = id;

                if (allGridView.Rows.Count > 0)
                    allGridView.HeaderRow.TableSection = TableRowSection.TableHeader;
            }
            catch (System.Data.ConstraintException ex)
            {
                Console.WriteLine("Exception of type {0} occurred.", ex.GetType());
            }

            conn.Close();
        }

        protected void Button3_Click(object sender, EventArgs e)
        {
            HDDID.Value = "";
            HiddenNum2.Value = "";
            HiddenNum3.Value = "";
            Clear();
            if (allGridView.Rows.Count > 0)
                allGridView.HeaderRow.TableSection = TableRowSection.TableHeader;

        }



        protected void LinkButtonDelete_Click(object sender, EventArgs e)
        {
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            try
            {
                conn.Open();

                string id = ((LinkButton)sender).CommandArgument;
                OracleCommand Delete = new OracleCommand("DELETE FROM BLEACHING_DEVICE WHERE  BL_DEVICE_ID = '" + int.Parse(id) + "' ");
                Delete.Connection = conn;
                Delete.CommandType = CommandType.Text;
                Delete.ExecuteNonQuery();

                int rowsAffected = Delete.ExecuteNonQuery();
                if (rowsAffected == 0)
                {

                    Response.Write("<script>alert('Item Deleted Successfuly');</script>");
                    BindBleaching();
                }

            }
            catch (System.Data.ConstraintException ex)
            {
                Console.WriteLine("Exception of type {0} occurred.", ex.GetType());
            }
            Session.ToString();
            conn.Close();
        }

        protected void LinkButtonDelete_Click1(object sender, EventArgs e)
        {
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            try
            {
                conn.Open();

                string id = ((LinkButton)sender).CommandArgument;
                OracleCommand Delete = new OracleCommand("DELETE FROM IMPLANT_DEVICE WHERE  IM_DEVICE_ID = '" + int.Parse(id) + "' ");
                Delete.Connection = conn;
                Delete.CommandType = CommandType.Text;
                Delete.ExecuteNonQuery();

                int rowsAffected = Delete.ExecuteNonQuery();
                if (rowsAffected == 0)
                {

                    Response.Write("<script>alert('Item Deleted Successfuly');</script>");
                    BindImplant();
                }

            }
            catch (System.Data.ConstraintException ex)
            {
                Console.WriteLine("Exception of type {0} occurred.", ex.GetType());
            }
            Session.ToString();
            conn.Close();
        }

        protected void LinkButtonDelete_Click2(object sender, EventArgs e)
        {
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            try
            {
                conn.Open();

                string id = ((LinkButton)sender).CommandArgument;
                OracleCommand Delete = new OracleCommand("DELETE FROM PROVIDING_DEVICE WHERE  PR_DEVICE_ID = '" + int.Parse(id) + "' ");
                Delete.Connection = conn;
                Delete.CommandType = CommandType.Text;
                Delete.ExecuteNonQuery();

                int rowsAffected = Delete.ExecuteNonQuery();
                if (rowsAffected == 0)
                {

                    Response.Write("<script>alert('Item Deleted Successfuly');</script>");
                    BindProviding();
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
            HDDID.Value = "";
            txtBleachDeviceName.Text = "";
            txtImplantDevicesName.Text = "";
            txtProvidingDevicesName.Text = "";
        }

       
    }
}