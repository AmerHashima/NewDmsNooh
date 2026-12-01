using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.IO;
using System.Web.Services;

namespace NEWDMS.Appointment
{
    public class FunPatientsa
    {
        public string name_en { get; set; }
        public string name_ar { get; set; }


    }
    public partial class UploadDocTable : System.Web.UI.Page
    {


        ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];

        protected void Page_Load(object sender, EventArgs e)
        {

        }


        [WebMethod(true)]
        public static dynamic GetPatientNameByFileNo(int fileNo)
        {

            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;


            //  DateTime date = WebHelper.DateFormat(dt);

            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_GetPatientByFileNo"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("P_fileNo", OracleDbType.Int32).Value = fileNo;
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);

            List<FunPatientsa> vp = new List<FunPatientsa>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                FunPatientsa v = new FunPatientsa();
                v.name_en = dr["NAME"].ToString();
                v.name_ar = dr["NAME_AR"].ToString();

                vp.Add(v);


            }

            return vp;


        }


        protected void SaveUploads_Click(object sender, EventArgs e)
        {
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;
            try
            {

                conn.Open();

                string UploadCivil_strname = Path.GetFileName(Guid.NewGuid() + "_" + UploadCivil_img.FileName.ToString());
                string fileExtension1 = Path.GetExtension(UploadCivil_strname);
                if (UploadCivil_img.FileName.ToString() != string.Empty)
                    UploadCivil_img.PostedFile.SaveAs(Server.MapPath("../DOCUMENTS/") + UploadCivil_strname);


                string UploadInsurande_strname = Path.GetFileName(Guid.NewGuid() + "_" + UploadInsurande_img.FileName.ToString());
                string fileExtension2 = Path.GetExtension(UploadInsurande_strname);
                if (UploadInsurande_img.FileName.ToString() != string.Empty)
                    UploadInsurande_img.PostedFile.SaveAs(Server.MapPath("../DOCUMENTS/") + UploadInsurande_strname);

                string Uploadsurgery_strname = Path.GetFileName(Guid.NewGuid() + "_" + Uploadsurgery_img.FileName.ToString());
                string fileExtension3 = Path.GetExtension(Uploadsurgery_strname);
                if (Uploadsurgery_img.FileName.ToString() != string.Empty)
                    Uploadsurgery_img.PostedFile.SaveAs(Server.MapPath("../DOCUMENTS/") + Uploadsurgery_strname);

                string FileUpload1_strname = Path.GetFileName(Guid.NewGuid() + "_" + FileUpload1.FileName.ToString());
                string fileExtension4 = Path.GetExtension(FileUpload1_strname);
                if (FileUpload1.FileName.ToString() != string.Empty)
                    FileUpload1.PostedFile.SaveAs(Server.MapPath("../DOCUMENTS/") + FileUpload1_strname);

                string FileUpload2_strname = Path.GetFileName(Guid.NewGuid() + "_" + FileUpload2.FileName.ToString());
                string fileExtension5 = Path.GetExtension(FileUpload2_strname);
                if (FileUpload2.FileName.ToString() != string.Empty)
                    FileUpload2.PostedFile.SaveAs(Server.MapPath("../DOCUMENTS/") + FileUpload2_strname);

                string FileUpload3_strname = Path.GetFileName(Guid.NewGuid() + "_" + FileUpload3.FileName.ToString());
                string fileExtension6 = Path.GetExtension(FileUpload3_strname);
                if (FileUpload3.FileName.ToString() != string.Empty)
                    FileUpload3.PostedFile.SaveAs(Server.MapPath("../DOCUMENTS/") + FileUpload3_strname);

                string FileUpload4_strname = Path.GetFileName(Guid.NewGuid() + "_" + FileUpload4.FileName.ToString());
                string fileExtension7 = Path.GetExtension(FileUpload4_strname);
                if (FileUpload4.FileName.ToString() != string.Empty)
                    FileUpload4.PostedFile.SaveAs(Server.MapPath("../DOCUMENTS/") + FileUpload4_strname);

                string FileUpload5_strname = Path.GetFileName(Guid.NewGuid() + "_" + FileUpload5.FileName.ToString());
                string fileExtension8 = Path.GetExtension(FileUpload5_strname);
                if (FileUpload5.FileName.ToString() != string.Empty)
                    FileUpload5.PostedFile.SaveAs(Server.MapPath("../DOCUMENTS/") + FileUpload5_strname);


                OracleCommand INSERTVisit = new OracleCommand("INSERT INTO PATIENT_FILE_DOCUMENTS (PATIENT_FILENO,P_CIVIL_ID,P_INS_CARD,P_UPLOAD_SURGERY,FILEUPLOAD1,FILEUPLOAD2,FILEUPLOAD3,FILEUPLOAD4,FILEUPLOAD5) VALUES ('"
                    + txtfileno.Text + "' , '"
                    + UploadCivil_strname + "','"
                    + UploadInsurande_strname + "','"
                    + Uploadsurgery_strname + "','"
                    + FileUpload1_strname + "','"
                    + FileUpload2_strname + "','"
                    + FileUpload3_strname + "','"
                    + FileUpload4_strname + "','"
                    + FileUpload5_strname + "' )");

                INSERTVisit.Connection = conn;
                INSERTVisit.CommandType = CommandType.Text;
                INSERTVisit.ExecuteNonQuery();

                WebHelper.ShowMSG(this, "تم الحفظ بنجاح", "Data Saved Successfully", 1);





                // Clear();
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


    }
}