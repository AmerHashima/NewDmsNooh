using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Globalization;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace NEWDMS.Appointment
{
    public partial class Patient_Tablet_Confirm : System.Web.UI.Page
    {
        public class FunConfirmPatient
        {
            public string ID { get; set; }
            public string NAME { get; set; }
            public string NAME_AR { get; set; }
            public string CIVIL_ID { get; set; }
            public string PATIENT_MOBILE { get; set; }
            public string BRANCH_NAME { get; set; }
            public string CONFIRMTYPE { get; set; }
            public string FILE_NO { get; set; }
        }
        public class GetCONFIRM_DATA
        {
            public string IDS { get; set; }
            public string BRANCH_NO { get; set; }
            public string NAME { get; set; }
            public string NAME_AR { get; set; }
            public string FILE_DATE { get; set; }
            public string CIVIL_ID { get; set; }
            public string BIRTH_DATE { get; set; }
            public string PATIENT_MOBILE { get; set; }
            public string SOURCE { get; set; }
            public string GENDER { get; set; }
            public string NATIONALITY { get; set; }
            public string MARITAL_STATUS { get; set; }
            public string STATE { get; set; }
            public string AREA { get; set; }
            public string HOSPITAL_IN { get; set; }
            public string ALLERGIC_MEDICNE { get; set; }
            public string BLOOD_DISEASE { get; set; }
            public string IS_HEART_DISEASE { get; set; }
            public string IS_KIDNEY_PROBLEM { get; set; }
            public string IS_LIVER_PROBLEM { get; set; }
            public string IS_LUNG_PROBLEMS { get; set; }
            public string IS_ASTHAMA { get; set; }
            public string IS_DIABTIC { get; set; }
            public string IS_PROLONGED_BLEEDING { get; set; }
            public string IS_HIGH_BLOOD_PRESSURE { get; set; }
            public string IS_HIGH_BLOOD_PRESSURE_MEDCINE { get; set; }
            public string IS_PREGNANT { get; set; }
            public string OTHER_PROBLEM { get; set; }


        }

        protected void Page_Load(object sender, EventArgs e)
        {

        }





        [WebMethod(true)]
        public static dynamic PatientTabletConfirm(string dt, int branch_id)
        {
            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;


            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_CONFIRM_PATIENT"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc

            cmd.Parameters.Add("A_DT", OracleDbType.Varchar2).Value = dt;
            cmd.Parameters.Add("A_BRANCH", OracleDbType.Int32).Value = branch_id;
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);

            List<FunConfirmPatient> vp = new List<FunConfirmPatient>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                FunConfirmPatient v = new FunConfirmPatient();
                v.ID = dr["ID"].ToString();
                v.NAME = dr["NAME"].ToString();
                v.NAME_AR = dr["NAME_AR"].ToString();
                v.CIVIL_ID = dr["CIVIL_ID"].ToString();
                v.PATIENT_MOBILE = dr["PATIENT_MOBILE"].ToString();
                v.BRANCH_NAME = dr["BRANCH_NAME"].ToString();
                v.CONFIRMTYPE = dr["CONFIRMTYPE"].ToString();
                v.FILE_NO = dr["FILE_NO"].ToString();

                vp.Add(v);


            }



            return vp;


        }

        [WebMethod(true)]
        public static dynamic ConfirmData(int ID)
        {
            ConnectionStringSettings connectionStringSettings = ConfigurationManager.ConnectionStrings["OracleDbContext"];
            OracleConnection conn = new OracleConnection();
            conn.ConnectionString = connectionStringSettings.ConnectionString;


            DataSet ds = new DataSet();
            OracleCommand cmd = new OracleCommand();
            OracleDataAdapter adap = new OracleDataAdapter(cmd);
            cmd.Connection = conn; //database connection
            cmd.CommandText = "SP_CONFIRM_DATA"; //  Stored procedure name
            cmd.CommandType = CommandType.StoredProcedure; // set it to stored proc
            cmd.Parameters.Add("ID", OracleDbType.Int32).Value = ID;
            cmd.Parameters.Add("A_CL", OracleDbType.RefCursor).Direction = ParameterDirection.Output;
            adap.Fill(ds);


            List<GetCONFIRM_DATA> vp = new List<GetCONFIRM_DATA>();

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                GetCONFIRM_DATA v = new GetCONFIRM_DATA();
                v.IDS = dr["ID"].ToString();
                v.BRANCH_NO = dr["BRANCH_NO"].ToString();
                v.NAME = dr["NAME"].ToString();
                v.NAME_AR = dr["NAME_AR"].ToString();
                v.FILE_DATE = Convert.ToDateTime(dr["FILE_DATE"]).ToString("dd/MM/yyyy");
                v.CIVIL_ID = dr["CIVIL_ID"].ToString();
                v.BIRTH_DATE = Convert.ToDateTime(dr["BIRTH_DATE"]).ToString("dd/MM/yyyy");
                v.PATIENT_MOBILE = dr["PATIENT_MOBILE"].ToString();
                v.SOURCE = dr["SOURCE"].ToString();
                v.GENDER = dr["GENDER"].ToString();
                v.NATIONALITY = dr["NATIONALITY"].ToString();
                v.MARITAL_STATUS = dr["MARITAL_STATUS"].ToString();
                v.STATE = dr["STATE"].ToString();
                v.AREA = dr["AREA"].ToString();
                v.HOSPITAL_IN = dr["HOSPITAL_IN"].ToString();
                v.ALLERGIC_MEDICNE = dr["ALLERGIC_MEDICNE"].ToString();
                v.BLOOD_DISEASE = dr["BLOOD_DISEASE"].ToString();
                v.IS_HEART_DISEASE = dr["IS_HEART_DISEASE"].ToString();
                v.IS_KIDNEY_PROBLEM = dr["IS_KIDNEY_PROBLEM"].ToString();
                v.IS_LIVER_PROBLEM = dr["IS_LIVER_PROBLEM"].ToString();
                v.IS_LUNG_PROBLEMS = dr["IS_LUNG_PROBLEMS"].ToString();
                v.IS_ASTHAMA = dr["IS_ASTHAMA"].ToString();
                v.IS_DIABTIC = dr["IS_DIABTIC"].ToString();
                v.IS_PROLONGED_BLEEDING = dr["IS_PROLONGED_BLEEDING"].ToString();
                v.IS_HIGH_BLOOD_PRESSURE = dr["IS_HIGH_BLOOD_PRESSURE"].ToString();
                v.IS_HIGH_BLOOD_PRESSURE_MEDCINE = dr["IS_HIGH_BLOOD_PRESSURE_MEDCINE"].ToString();
                v.IS_PREGNANT = dr["IS_PREGNANT"].ToString();
                v.OTHER_PROBLEM = dr["OTHER_PROBLEM"].ToString();


                vp.Add(v);


                try
                {

                    conn.Open();

                    //  OnlineInsert();
                    // DateTime filenoDate = WebHelper.DateFormat(FILE_DATE);
                    // DateTime BirthDay = WebHelper.DateFormat(BIRTH_DATE);
                    var createdate = DateTime.Now.ToString("dd/MM/yyyy hh:mm:ss tt", CultureInfo.InvariantCulture);

                    DataSet1TableAdapters.QueriesTableAdapter Qu = new DataSet1TableAdapters.QueriesTableAdapter();
                    var FileNo = Qu.GetMAXPatientFileNo().ToString();

                    OracleCommand INSERTVisit = new OracleCommand("INSERT INTO PATIENT_FILE (PF_SEQ,BRANCH_NO,FILE_NO,NAME,FILE_DATE,CIVIL_ID,PATIENT_MOBILE,GENDER,NATIONALITY,NAME_AR,BIRTH_DATE,MARITAL_STATUS,COURSE,CREATED_BY,CREATED_DATE,STATE,AREA,HOSPITAL_IN,ALLERGIC_MEDICNE,BLOOD_DISEASE,IS_HEART_DISEASE,IS_KIDNEY_PROBLEM,IS_LIVER_PROBLEM,IS_LUNG_PROBLEMS,IS_ASTHAMA,IS_DIABTIC,IS_PROLONGED_BLEEDING,IS_HIGH_BLOOD_PRESSURE,IS_HIGH_BLOOD_PRESSURE_MEDCINE,IS_PREGNANT,VIP_DISCOUNT,BLACK_LIST_REASON) VALUES ('"
                        + FileNo + "','"
                        + v.BRANCH_NO + "','"
                        + FileNo + "','"
                        + v.NAME + "',to_date('" + v.FILE_DATE + "', 'DD/MM/YYYY'),'"
                        + v.CIVIL_ID + "','"
                        + v.PATIENT_MOBILE + "','"
                        + v.GENDER + "','"
                        + v.NATIONALITY + "','"
                        + v.NAME_AR + "',to_date('" + v.BIRTH_DATE + "', 'DD/MM/YYYY'),'"
                        + v.MARITAL_STATUS + "','"
                        + v.SOURCE + "','"
                        + HttpContext.Current.Session["NAME_Emp"].ToString() + "',to_date('" + createdate + "', 'DD/MM/YYYY hh:mi:ss am'),'"
                        + v.STATE + "','"
                        + v.AREA + "','"
                        + v.HOSPITAL_IN + "','"
                        + v.ALLERGIC_MEDICNE + "','"
                        + v.BLOOD_DISEASE + "','"
                        + v.IS_HEART_DISEASE + "','"
                        + v.IS_KIDNEY_PROBLEM + "','"
                        + v.IS_LIVER_PROBLEM + "','"
                        + v.IS_LUNG_PROBLEMS + "','"
                        + v.IS_ASTHAMA + "','"
                        + v.IS_DIABTIC + "','"
                        + v.IS_PROLONGED_BLEEDING + "','"
                        + v.IS_HIGH_BLOOD_PRESSURE + "','"
                        + v.IS_HIGH_BLOOD_PRESSURE_MEDCINE + "','"
                        + v.IS_PREGNANT + "','" + v.IDS + "','"+ v.OTHER_PROBLEM + "' )");

                    INSERTVisit.Connection = conn;
                    INSERTVisit.CommandType = CommandType.Text;
                    INSERTVisit.ExecuteNonQuery();


                    OracleCommand UpdatePAA_SEQ = new OracleCommand("UPDATE PATIENT_FILE_TABLET SET CONFIRMTYPE='Y'  WHERE ID = '" + ID + "'  ", conn);
                    UpdatePAA_SEQ.Connection = conn;
                    UpdatePAA_SEQ.CommandType = CommandType.Text;
                    UpdatePAA_SEQ.ExecuteNonQuery();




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
            return vp;







        }


    }
}