using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Drawing.Imaging;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace NEWDMS.Appointment
{
    public partial class Patient_Tablet_register : System.Web.UI.Page
    {
        ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
        protected void Page_Load(object sender, EventArgs e)
        {

            if (!Page.IsPostBack)
            {
                BindDropSources();
                BindDropNation();
                BindKuwaitArea();
                BindKuwaitStates();
            }
        }

        private void BindDropSources()
        {
            DataSet1TableAdapters.LOOKUP_CODETableAdapter da = new DataSet1TableAdapters.LOOKUP_CODETableAdapter();

            dropsource.DataSource = da.GetAllLookups().Where(a => a.LOOKUP_TYPE_ID == 5);
            dropsource.DataTextField = "LOOKUP_DESC";
            dropsource.DataValueField = "LOOKUP_CODE";
            dropsource.DataBind();
            dropsource.Items.Insert(0, new ListItem(" ", ""));
        }

        private void BindDropNation()
        {
            DataSet1TableAdapters.LOOKUP_CODETableAdapter da = new DataSet1TableAdapters.LOOKUP_CODETableAdapter();

            DropNationality.DataSource = da.GetAllLookups().Where(a => a.LOOKUP_TYPE_ID == 1).OrderBy(a => a.LOOKUP_CODE_ID);
            DropNationality.DataTextField = "LOOKUP_DESC";
            DropNationality.DataValueField = "LOOKUP_CODE";
            DropNationality.DataBind();
            DropNationality.Items.Insert(0, new ListItem("", ""));
        }

        private void BindKuwaitArea()
        {
            DataSet1TableAdapters.KUWAIT_AREASTableAdapter da = new DataSet1TableAdapters.KUWAIT_AREASTableAdapter();

            dropArea.DataSource = da.GetKuwaitArea();
            dropArea.DataTextField = "AREA_NAME";
            dropArea.DataValueField = "AREA_CODE";
            dropArea.DataBind();
            dropArea.Items.Insert(0, new ListItem(" ", ""));
        }

        private void BindKuwaitStates()
        {
            DataSet1TableAdapters.KUWAIT_STATESTableAdapter da = new DataSet1TableAdapters.KUWAIT_STATESTableAdapter();

            dropState.DataSource = da.GetKuwaitStates();
            dropState.DataTextField = "STATE_NAME";
            dropState.DataValueField = "STATE_CODE";
            dropState.DataBind();
            //dropState.Items.Insert(0, new ListItem(" ", ""));
        }


        private bool CivilIDExist()
        {


            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            DataTable ds = new DataTable();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_CheckCivilID"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("P_civilID", OracleDbType.Varchar2).Value = txtcivilid.Text;
            cmd.Parameters.Add("CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);


            if (ds.Rows.Count > 0)
            {
                var CivilIDEx = ds.Rows[0]["CIVIL_ID"].ToString().Any();

                if (CivilIDEx)
                    return true;
            }
            return false;

        }

        private bool CivilIDExistTablet()
        {


            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;

            DataTable ds = new DataTable();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_CheckCivilIDTABLET"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("P_civilID", OracleDbType.Varchar2).Value = txtcivilid.Text;
            cmd.Parameters.Add("CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);


            if (ds.Rows.Count > 0)
            {
                var CivilIDEx = ds.Rows[0]["CIVIL_ID"].ToString().Any();

                if (CivilIDEx)
                    return true;
            }
            return false;

        }




        protected void SavePatientTablet_Click(object sender, EventArgs e)
        {
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;
            try
            {

                conn.Open();

                if (CivilIDExistTablet())
                {
                    if (txtcivilid.Text == "0" || txtcivilid.Text == "00" || txtcivilid.Text == "000" || txtcivilid.Text == "0000" || txtcivilid.Text == "00000")
                    {

                    }
                    else
                    {
                        WebHelper.ShowMSG(Page, "", "Data Is Already Saved Please Telling Reception", 2);
                        return;
                    }

                }

                if (CivilIDExist())
                {
                    if (txtcivilid.Text == "0" || txtcivilid.Text == "00" || txtcivilid.Text == "000" || txtcivilid.Text == "0000" || txtcivilid.Text == "00000")
                    {

                    }
                    else
                    {
                        WebHelper.ShowMSG(Page, "الرقم المدنى هذا موجود بالفعل", "This Civil ID is already existed", 2);
                        return;
                    }

                }



                DateTime BirthDay = WebHelper.DateFormat(datemasked.Text);

                //var strname =  "ahmedAli.png";
                //var fileExtension = Path.Combine("signaturePhotos/", strname);
                //System.IO.File.WriteAllBytes(fileExtension, Convert.FromBase64String(signature64.Text.Replace("data:image/png;base64,", "")));



                string signature = signature64.Text;
                string concat = signature.Replace("data:image/png;base64,", "");
                byte[] imageBytes = Convert.FromBase64String(concat);

                MemoryStream ms = new MemoryStream(imageBytes, 0, imageBytes.Length);
                // Convert byte[] to Image
                ms.Write(imageBytes, 0, imageBytes.Length);
                System.Drawing.Image image = System.Drawing.Image.FromStream(ms, true);
                //save image
                image.Save(Server.MapPath("../signaturePhotos/" + txtcivilid.Text + ".png"));
                //image.Save(@"E:\backupsignaturePhotos\" + txtcivilid.Text + ".png"); //if you saving jpg file
               



                var myDateTime = DateTime.Now.ToString("dd/MM/yyyy", CultureInfo.InvariantCulture);
                OracleCommand INSERTVisit = new OracleCommand("INSERT INTO PATIENT_FILE_TABLET (BRANCH_NO,NAME,FILE_DATE,CIVIL_ID,PATIENT_MOBILE,GENDER,NATIONALITY,NAME_AR,BIRTH_DATE,MARITAL_STATUS,SOURCE,STATE,AREA,BLOODTYPE,SIGNATUREPHOTO,CONFIRMTYPE,HOSPITAL_IN,ALLERGIC_MEDICNE,BLOOD_DISEASE,IS_HEART_DISEASE,IS_KIDNEY_PROBLEM,IS_LIVER_PROBLEM,IS_LUNG_PROBLEMS,IS_ASTHAMA,IS_DIABTIC,IS_PROLONGED_BLEEDING,IS_HIGH_BLOOD_PRESSURE,IS_HIGH_BLOOD_PRESSURE_MEDCINE,IS_PREGNANT,other_problem) VALUES ('"
                    + HttpContext.Current.Session["UserBranch"].ToString() + "','"
                    + en_name.Text + "',to_date('" + myDateTime + "', 'DD/MM/YYYY '),'"
                    + txtcivilid.Text + "','"
                    + txtmob1.Text + "','"
                    + dropgender.SelectedValue + "','"
                    + DropNationality.SelectedValue + "','"
                    + ar_name.Text + "','"
                    + BirthDay.ToString("dd-MMM-yyyy") + "','"
                    + dropmaritalstatus.SelectedValue + "','"
                    + dropsource.SelectedValue + "','"
                    + dropState.SelectedValue + "','"
                    + dropArea.SelectedValue + "','"
                    + BLOODTYPE.SelectedValue + "','"
                    + txtcivilid.Text + ".png" + "','"
                    + Confirm.Value + "','"
                    + R1s.SelectedValue + "','"
                    + R7s.SelectedValue + "','"
                    + R10s.SelectedValue + "','"
                    + R2s.SelectedValue + "','"
                    + R3s.SelectedValue + "','"
                    + R4s.SelectedValue + "','"
                    + R5s.SelectedValue + "','"
                    + R6s.SelectedValue + "','"
                    + R8s.SelectedValue + "','"
                    + R9s.SelectedValue + "','"
                    + R11s.SelectedValue + "','"
                    + R12s.SelectedValue + "','"
                    + R13s.SelectedValue + "','"
                    + txtTother_problem.Value + "' )");

                INSERTVisit.Connection = conn;
                INSERTVisit.CommandType = CommandType.Text;
                INSERTVisit.ExecuteNonQuery();

                WebHelper.ShowMSG(this, "تم الحفظ بنجاح", "Data Saved Successfully", 1);
               // Page.ClientScript.RegisterStartupScript(this.GetType(), "close", "<script language=javascript>window.GetPatientNameByName();</script>");
                //  Response.Write("<script>opener.GetPatientNameByMobile();</script>");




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


        private void Clear()
        {
            ar_name.Text = "";
            en_name.Text = "";
            txtcivilid.Text = "";
            datemasked.Text = "";
            DropNationality.SelectedValue = "";
            dropgender.SelectedValue = "M";
            dropmaritalstatus.SelectedValue = "S";
            txtmob1.Text = "";
            dropsource.SelectedValue = "";
            BLOODTYPE.SelectedValue = "";
            dropState.SelectedValue = "1";
            dropArea.SelectedValue = "";
            signature64.Text = "";
            R1s.SelectedValue = "N";
            R2s.SelectedValue = "N";
            R3s.SelectedValue = "N";
            R4s.SelectedValue = "N";
            R5s.SelectedValue = "N";
            R6s.SelectedValue = "N";
            R7s.SelectedValue = "N";
            R8s.SelectedValue = "N";
            R9s.SelectedValue = "N";
            R10s.SelectedValue = "N";
            R11s.SelectedValue = "N";
            R12s.SelectedValue = "N";
            R13s.SelectedValue = "N";
            txtTother_problem.Value = "";
        }

      
    }
}